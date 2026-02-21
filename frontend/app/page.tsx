'use client'

import { useState } from 'react'
import { 
  GraduationCap, Shield, Award, CheckCircle, FileText, 
  Search, Building2, User, BookOpen, QrCode
} from 'lucide-react'
import styles from './page.module.css'

type UserRole = 'student' | 'institution' | 'employer' | null

export default function EduChain() {
  const [userRole, setUserRole] = useState<UserRole>(null)
  const [activeTab, setActiveTab] = useState<'credentials' | 'verify'>('credentials')

  return (
    <div className={styles.page}>
      <header className={styles.header}>
        <div className={styles.container}>
          <div className={styles.logo}>
            <GraduationCap className={styles.logoIcon} />
            <span>EduChain</span>
          </div>
          <nav className={styles.nav}>
            <a href="#how-it-works">How It Works</a>
            <a href="#credentials">Credentials</a>
            <a href="#about">About</a>
          </nav>
          <button className={styles.connectBtn}>Connect Wallet</button>
        </div>
      </header>

      {!userRole ? (
        <>
          <section className={styles.hero}>
            <div className={styles.container}>
              <div className={styles.seal}>
                <Award size={80} />
              </div>
              <h1>Blockchain-Verified Academic Credentials</h1>
              <p className={styles.heroSubtitle}>
                Tamper-proof degrees, instant verification, student-owned records. 
                The future of educational credentials is decentralized.
              </p>
              
              <div className={styles.roleSelect}>
                <button 
                  className={styles.roleCard}
                  onClick={() => setUserRole('student')}
                >
                  <User size={40} />
                  <h3>Students</h3>
                  <p>Own your credentials forever</p>
                </button>
                
                <button 
                  className={styles.roleCard}
                  onClick={() => setUserRole('institution')}
                >
                  <Building2 size={40} />
                  <h3>Institutions</h3>
                  <p>Issue verified credentials</p>
                </button>
                
                <button 
                  className={styles.roleCard}
                  onClick={() => setUserRole('employer')}
                >
                  <Search size={40} />
                  <h3>Employers</h3>
                  <p>Verify degrees instantly</p>
                </button>
              </div>
            </div>
          </section>

          <section className={styles.stats}>
            <div className={styles.container}>
              <div className={styles.statsGrid}>
                <div className={styles.stat}>
                  <div className={styles.statValue}>12,456</div>
                  <div className={styles.statLabel}>Credentials Issued</div>
                </div>
                <div className={styles.stat}>
                  <div className={styles.statValue}>87</div>
                  <div className={styles.statLabel}>Verified Institutions</div>
                </div>
                <div className={styles.stat}>
                  <div className={styles.statValue}>100%</div>
                  <div className={styles.statLabel}>Tamper-Proof</div>
                </div>
              </div>
            </div>
          </section>

          <section className={styles.features} id="how-it-works">
            <div className={styles.container}>
              <h2>How It Works</h2>
              <div className={styles.featureGrid}>
                <div className={styles.feature}>
                  <div className={styles.featureIcon}>
                    <Building2 size={48} />
                  </div>
                  <h3>Institution Verification</h3>
                  <p>Only accredited universities can issue credentials on-chain</p>
                </div>
                
                <div className={styles.feature}>
                  <div className={styles.featureIcon}>
                    <Award size={48} />
                  </div>
                  <h3>NFT Credentials</h3>
                  <p>Degrees minted as non-transferable NFTs upon graduation</p>
                </div>
                
                <div className={styles.feature}>
                  <div className={styles.featureIcon}>
                    <Shield size={48} />
                  </div>
                  <h3>Student Ownership</h3>
                  <p>You control your academic records forever</p>
                </div>
                
                <div className={styles.feature}>
                  <div className={styles.featureIcon}>
                    <CheckCircle size={48} />
                  </div>
                  <h3>Instant Verification</h3>
                  <p>Employers verify credentials in seconds, not weeks</p>
                </div>
              </div>
            </div>
          </section>
        </>
      ) : (
        <section className={styles.dashboard}>
          <div className={styles.container}>
            <div className={styles.dashboardHeader}>
              <h2>
                {userRole === 'student' && 'My Credentials'}
                {userRole === 'institution' && 'Institution Portal'}
                {userRole === 'employer' && 'Verification Portal'}
              </h2>
              <button className={styles.btnBack} onClick={() => setUserRole(null)}>
                ← Back
              </button>
            </div>

            {userRole !== 'employer' && (
              <div className={styles.tabs}>
                <button
                  className={`${styles.tab} ${activeTab === 'credentials' ? styles.tabActive : ''}`}
                  onClick={() => setActiveTab('credentials')}
                >
                  <Award size={20} />
                  {userRole === 'student' ? 'My Credentials' : 'Issue Credentials'}
                </button>
                <button
                  className={`${styles.tab} ${activeTab === 'verify' ? styles.tabActive : ''}`}
                  onClick={() => setActiveTab('verify')}
                >
                  <Search size={20} />
                  Verify
                </button>
              </div>
            )}

            {userRole === 'student' && (
              <div className={styles.credentialGrid}>
                <div className={styles.credentialCard}>
                  <div className={styles.credentialHeader}>
                    <BookOpen size={32} />
                  </div>
                  <h3>Bachelor of Science</h3>
                  <p className={styles.credentialField}>Computer Science</p>
                  <p className={styles.credentialInstitution}>Massachusetts Institute of Technology</p>
                  <div className={styles.credentialMeta}>
                    <span>Graduated: 2024</span>
                    <span>•</span>
                    <span>Token ID: #1234</span>
                  </div>
                  <div className={styles.credentialActions}>
                    <button className={styles.btnSecondary}>
                      <QrCode size={16} />
                      Share
                    </button>
                    <button className={styles.btnPrimary}>
                      View Details
                    </button>
                  </div>
                </div>

                <div className={styles.emptyState}>
                  <Award size={64} />
                  <p>No credentials yet</p>
                  <p className={styles.emptyHint}>Complete your degree to receive your NFT diploma</p>
                </div>
              </div>
            )}

            {userRole === 'institution' && (
              <div className={styles.issueForm}>
                <h3>Issue New Credential</h3>
                <form>
                  <div className={styles.formGroup}>
                    <label>Student Wallet Address</label>
                    <input type="text" placeholder="0x..." />
                  </div>
                  <div className={styles.formRow}>
                    <div className={styles.formGroup}>
                      <label>Credential Type</label>
                      <select>
                        <option>Bachelor's Degree</option>
                        <option>Master's Degree</option>
                        <option>PhD</option>
                        <option>Certificate</option>
                      </select>
                    </div>
                    <div className={styles.formGroup}>
                      <label>Field of Study</label>
                      <input type="text" placeholder="Computer Science" />
                    </div>
                  </div>
                  <button type="submit" className={styles.submitBtn}>
                    Issue Credential
                  </button>
                </form>
              </div>
            )}

            {userRole === 'employer' && (
              <div className={styles.verifySection}>
                <h3>Verify Educational Credential</h3>
                <div className={styles.verifyInput}>
                  <input type="text" placeholder="Enter credential ID or student wallet address" />
                  <button className={styles.btnPrimary}>
                    <Search size={20} />
                    Verify
                  </button>
                </div>
                <div className={styles.verifyResult}>
                  <Shield size={48} />
                  <p>Enter a credential ID to verify authenticity</p>
                </div>
              </div>
            )}
          </div>
        </section>
      )}

      <footer className={styles.footer}>
        <div className={styles.container}>
          <div className={styles.footerContent}>
            <GraduationCap size={32} />
            <p>© 2026 EduChain. Decentralized education credentials for the modern world.</p>
          </div>
        </div>
      </footer>
    </div>
  )
}
