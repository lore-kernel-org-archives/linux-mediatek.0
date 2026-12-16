Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFBC606A32E
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 19:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ImSTu4kf;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gKFNOKB9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wrn/fPQn388adhktpbjjmHLL11fQ6qLt1A0riVz7FGA=; b=ImSTu4kf9HGIL0
	IV3eN4Zh0qa4iYHtzhNHlswYt81RqZEak0u6Boil0G98uFxhfOQ5m/6UEx7dkRBSplI2Mrig1/upY
	jke72pGQCtGfEnD8gCLgnDgOGZ3DhGZTxLbXvaagDuZkG5LRZT+qFK+qHPNC6XjthmLzqfKpNPLhv
	gbJF/+a45z2NioXP5e/DWOWSO1Gh3TgykfieVbNKGa47Gp9oZyF90k3yrZFFJXwYhuTK57oSUbopI
	MOdXst9O7D3vL8P0IB/nj7SObYWO6f1gZCegko0jgcwyJa74akwHJmU1z/sZrE6vNPcgAQxNvUTU1
	SaASRhGGQvu6mpfdb8OQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdupd-0000000ExSY-22jP;
	Wed, 16 Dec 2026 19:38:33 +0000
Received: from sonic303-22.consmr.mail.sg3.yahoo.com ([106.10.242.39])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdupW-0000000ExM5-3mhb
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 19:38:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797449902; bh=wrn/fPQn388adhktpbjjmHLL11fQ6qLt1A0riVz7FGA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=gKFNOKB9ZAdjIpExoONUQEnfMsC+T5fzeoyHgAlY4IXOzJS5p2ow7mSaNW/QAtH8zWr/n5o+Ltk
 bkWb2SxMaiOpMEUjW2gsViijlJi7oyd/1Ua8BcJtM+Dtg23PxX8AG9TtZY9uto/kRtOXu4l9sUJIV
 LKd7KY5bDmtldKNTo+88SUERK7dPIbCK88AO4UO//tMWB/rxamHgtbjiHYXzw59M0BYGIHtsF3rbm
 GIqIL7fg4VglRs28XtBTJlIkXNCPKOiBJygp1pI5bB+Qrd7RdzsayFk1vH4M0IPtKS9RBX0cUpj2A
 6/hA7Gg701QlntDmXsmjvqGUNTsbOGpHk4mQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797449902; bh=cNrIA1dd4NkKfBZwlfn0N4ZVgvQnPPiorbMozsNLMmM=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=iU+aR/82vI34G3FDb7QGcsAQdE4
 iDg57kpMLa81xs3WTWW5job7J29TUjTEAg6rgJaLz1Ofb1+otFkP0Bo2OHJ7tcW2dyZ96/HmO1KaN
 l9sC3WZtFMOUfYBChFFGIaxasJ+6yU3JEKnBfo+kK6X8+FWd5k6OG49+9YYW7038IUL3fd68by/oi
 DH8Xu1qQbYKlMTlRimD62YLRjlzadGbgcGP/mWp3Rdzd0hbPAYf3WTfGz8NVcqlb7ERGG0s1/P2D7
 xiKqrM92REiWc105oTwrqmSuj/JM+clx48XGj9Fx8MGZJlmTpP/YU8OEm4ogLwCm69ffk6YB/MSmZ
 g6HwTUA==
X-YMail-OSG: NN9qT5gVM1ksasAIDVCQBE4RHBObgtXtAmtnZxvw.WLWEkJ2i1JABjY1TjwaheO
 xmTx8bYS_r3daiQqGdhTvWpHYfVLrhgRtKjleZE9TDr6cao8XbF4JndOJUVcoPMHzFVbRR7Zs9hD
 bLgrppMDlSJF5hJEMnYkeed6xrniyQhWOaJstPgG0g8tybsk.prbsuXTWdCVYlYVu6Erv_kBQJYs
 lykgCH.HAzYSSpA2l6SK1KJpFACQNTofYC6Hkf9qnzVFdpEpji2mL92onKNjanOGSyRYTRxUam73
 QNd0Bx9lJ7qmVNet2goaKwexnvjB9lgwv7xG_3llJuWCbuns0h.z3G2er5I1tofjKedM9asOQ2Dq
 A5u0qKyXpggQUX7NwOkxusTvI5Z24PLF3sdA.LHDpNlvHVGK9fu1kfhB0sFHtLJroCFD_31fYLqn
 0XFZS7UYdRlDC4KzAQiSCLFpDZAvRTtRQf_n_p0Qrmzv_BQR2i.k2uLLgtfCDqAXuCU57VmRWD3D
 c03RAUMQjknIJyKMM7vpXld_4zlAY38mbFyzQ4Lp8nH6VQ9U_IJAdIihRm1oOheJjgThHNchdN9p
 qPCgEQBwVwuS7l8fFreON7g0P.OizIDfgma6aSpJjo00hMEx5hD6eZlggEGd00BJ.Ss1EVTmMuOq
 1Jav8i6jJE5JIHE9pI2EoVsrmdzDJMOx2oH0eq72v_fepVb9B36C6dAZiaKXR7mPZ0FViYyxa07X
 mh8dsOJ1T4K202zGVeawtQL9WW3gveob0V5i5EYaY8A2kt_9Q6DxMTYJfsSte7lfMpMrtMubbhnn
 UYusrynZuYlKrsF4Pn7HWO4gh.Zxn.Z.elG0KC8jmurGdv.Ma2j7c_keX.FPLOFMyxZJwdpLaVtg
 DCg3DNyaS_wD4c45G.gGcT5hjYEgkKWiw8cV84JAmFD_M8TKId4opMqp8uYpX4Vkz8bMrhcsOopl
 5u7yYyem6NZRCLmObFpYVXYP7cmpEU1FKLNE_SIDl_A9mi0b6qIFrK5m1XIqoCvJ0meFQ0rl5FtR
 grCiq59jEAscWaN6Btyuakm4WgJFjjMqrX74eH0fPgJeuF66O42QGEhaJ6F.Puu2dlyqV_B8n.WV
 o_zqNzhaADxxUDcSKS1NAJg_UEasfBRuC0GFmsu1e22ZT5dYyFaE2PQceBDE.XpyHUkYOvg3RDQt
 5hMkbLbHCoe.t_agk76fUAAdz4avsaW4cZcuwXUx88rhT4bXbzJiOj3vfSoKhGWOUjVRmdbiJANK
 IQZnL9gGul4BGwWUtNHxAcafbYpS7ay4yGQzr8gf5a5tYL1xkT4gV0Bi2hugYzYwLGNR1WoEFZxR
 cw7Rx1xW2hqdCnv.gWnIdL0bIS50aP54z5BaHLcsJBzoCNaXS3_Op2vwklTrcaBvrwjLi27BudPv
 I8tpvgg.5MyA6EDmnwJWHoYKCPe.DQzmBNCiFnSvFEUrb23FAT8rqXd7yGTTN9R69XsZdl7uoACB
 w.0hNmUJjGE0wYo8rCnOOzFEb2b1COGKdqvJ7dA_MywCpzN42OwB_S13Ut65YsIogZLKpQuvCiIS
 9gavQspp8dmegV2Xu2TOYGRGwmVFJykFEKaCiXpKj3r3cJdxRdmwZP_9suIiR5g1mL8rKgBPz2OF
 _7cnqz2_9yaFl7dXTXCZFBviHhokp3oA6jheJ_pw1G2jySph3qViX82SXQKbkxonY6xypyVc1Zev
 00hA3gw2a63oRk5E8gyiJsOOIU8r85fC_nh1YxydVo_M_k9GTIKOjJwrh1HP4_TfnuwA2S78D.63
 3TmcGiJUF0OgNOQ7NM9U1DAcUX4dOos.oNAUrh5ougYNPTOSRrykjsBunkSvPuO0QaMF9YT9Lwjh
 HCovmOthN.iv5ZIrsFHGUH.0lC6GcHqR_QQbhlizM8_76tlCpp.a7DzcKmtQuoPVaFuJh7W5DIfs
 Y2tgiYHFjyk_972PqKmMtUcn0cgBW6KIXHuVyMzczO8U5ZT98FsFGaYSlNb31Uo_8yWWcVDRk76e
 _5Y5I92ue8eDItROADM6KMEf0UW7jTieNuamDRZ8C_DU.zkl07k927hn64th0GTOjhUFARtfp4IB
 dsfH5.nM.M2BB9bHbCf7OJZgz6e4w1LGi535msLYeACLiYvdHQas.0HdqQO57Dq_LbAvKVE83.FB
 eyH9hThsoVkyt5Pbp5Rhfrix_RCX3SJomcdX3C0VTxHMHeBX9Bu6XPwpd73pHGwwDMKZ1c77dYVN
 KSSW3T8GJLK1Nq7w78WJJJ41PGwlPyDACCOK8XZOJ79IL5vdK0w--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 0c3150e5-80d8-4841-b8ae-6eefa4fa9c2e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 19:38:22 +0000
Received: by hermes--production-sg3-5ff9d6888d-2hxpk (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 3b4dc3819756228ab23430481df02433;
          Wed, 16 Dec 2026 19:38:17 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	angelogioacchino.delregno@collabora.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	matthias.bgg@gmail.com,
	p.zabel@pengutronix.de,
	ehristev@kernel.org,
	chun-jie.chen@mediatek.com,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: mediatek: Add MT6983 basic clock support
Date: Thu, 17 Dec 2026 01:08:06 +0530
Message-ID: <20261216193810.868483-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com>
References: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_113828_510510_5B1104FD 
X-CRM114-Status: UNSURE (   2.70  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roman,

Sorry, the v2 link in my previous mail is wrong. The right one is:
https://lore.kernel.org/r/20261217-aries-clk-v2-0-812507bed2a1@yahoo.com

Best regards,
Venkat

