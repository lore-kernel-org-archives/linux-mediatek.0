Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3BF606A333
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 05:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U5pEWtye;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=qGv1tv2Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pQAgPMse95IHw6x4yr1Ll8tA5poRgGa6C1lD6Qqx6fY=; b=U5pEWtyee+mLXf
	HeToQod82CIwdmb8NGnKA+hChsqdVWLdUYptB9hsJPOVD9AXPktCAX8LG2Dntin7KgoVLIuNiK+vA
	qQaPU8AEcbc6d2/hHN76krXHkZrgzfj+zwbDN9kswFoJZgimDiLFr4/MvLEDyjSu9IBGYl1r8lgFX
	Bk/zCIO+SXNLO4t1eL958oBZ7Mar0qp2N+KTxJ0lD+4nLo1RbCk7Bo5WA0PLsSCOdmFRAKC7WB6bO
	NHT8vr03VpbB/uq2HtImxj6+F/6TDXwUPGKXeCFwOvtZGYgPhNqCOWH/5OHYpHhQI0FXBNAtjCXME
	g4hR9I/XjzA3DxIFBPvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsed-00000009n3d-2WqC;
	Tue, 22 Dec 2026 05:43:19 +0000
Received: from sonic312-48.consmr.mail.sg3.yahoo.com ([106.10.244.238])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsea-00000009n2Q-3EqU
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 05:43:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797918193; bh=pQAgPMse95IHw6x4yr1Ll8tA5poRgGa6C1lD6Qqx6fY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=qGv1tv2ZIwMq0FXzfDMoNAbP2usa7OOiFSHCODDQ66flsD7xccwzzDDrIxv7DqgsKOiQXUvaoxV
 8W+NjNZBcEmMcQp1JZjKDmMHMNle1n/DoYUzQxQQyhx6NpwLZrIj/zeXp5C8kshEq5/m7duwAtkvU
 Scgihjg5JkM2fLsdiaqfYHWUG78Im6/30uVsIs5PGq/VFar7XvOkwk67BHNBqf+2AIX17m64MfXrG
 iDNfVz7C4UCvXfdP4SC8fOeAU8BdpV7bGptXhiSnRTFtQPLDoe9gz1ud1nMQGREmae67EAeSzxk1M
 N9j88uzqJkms8SnyhxK4nCrJtcS3BrlyRM0g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797918193; bh=hMTgUsWi4Ra2sp/yyZnjRAh+APSjKWad4YKLQFdsHdS=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=AIfFbz2t2CUL8gUh53iG2P3y0Sp
 JPECO6Fw29C+yS81aQzxYPW7teM32ehHYXlGCY7NxKf0bfyRhUmaoxYBIncc8aVU4nezVMY2DC0D7
 oBZd+HndGAkFzrhNXyIkfL1iRVQgX7JDp51MV4i15NPvr3T+j5S5r2bZZPLKmEgtDXgdDdmqPZfpU
 Y+K8jpCvDXEqr/612WdIQR3ZHU7rpgGBFBZtrPbJjO0WkoDS4JhaJdMDuM9pFLnHB0xtd415aXxDl
 9/dFifPMyas/UqPdwco3PovGGz7t2JO0jCFAO2dVDMy0tGFCFRRzikOh+kfklpIOD3JvJ4j6wUErV
 ruiDiaA==
X-YMail-OSG: RvBzc6UVM1mnjF06PMU3cQ2XS8QqA2NuBniYy21CTgZr5bVcmIjGfXlUUs5sKLS
 yuRkk4xqfmw.klQaWTI_FWA5pzN_SRSVK2jQ9qPNna3mj3fP8Q7tyUf4QFAePM67TsM4b0XFmzCe
 doWtDbf6D.odK6W6yHxigVIwQro9PvrrVWgdl_HYgaAs0A9h5xZG5xiG.cT2ITrDoSvpRUI1dg86
 QbkdqZzQnfchQuz1M9x8HF9tnD40FyPdLBgKNrjozXR_nA5JVl.6Uvcabe_.oucvwQPIviVZqWiG
 P6gOTrYRq.4B5xHU63T07DLRyfg_jonOVBz9SGTdHxmoDlg_uBh.i1yGOgX6Gn3m2cs_9xhw6lPx
 PxrfPM1y3CoI.hIliohWI64.1FRn8NT4GFjZ.pKXgNmKhCeyz_c2ZsDP61zfgxMJcSxPMMjlBEar
 moDkiI7VqgyFJuAfDp5o7U0ZN16YQrUPmx6A_9tKi1GVzNuIiSXYnCbOLXUHJv1OEMp_v0ePY2ix
 .AdqJDCtVOEQTvmWFC1w9VGl7pf.iOvX18JfZ3ohwR989I1Bt49ZOG7OYLytWE2bTOJ078bKTc3M
 9tieEEX_SiJGDwK.n7.XMb4yef6Re1RF6rZehHYs7qCu66q9uhrEq0nj69HHDjp8MS.6E6h7lwId
 x3COiq0fkRHZGvpiCfNaIDJSRDaOGSEH3KbFNr63iD_6yMfI6DbJEWZiIb0maWsVIuzzVvBn0p0C
 GpW4jlOFABIvQpb9nxP_ZEUGK1tL2HXiLUhH1PrM6xaL4frkQDJVSjkX3LuGupXsHSSaY.zDIcH.
 DaBbMxYPvNNlaKpEI2.75LHg4TGr4MU2ogDsutzWw1BMI1wQYF37xl.NhFRtz6wOPVP9JGQMo6s6
 RsA1eTOUQarBbBb1uiFeXfPHnW4Jpuc.RHr86jaMo_WDLbHJVRomUmI2QfUqX_VKRRqs5KeyeahL
 hnOP579rRiL_0_se11HsUpBZCRifpALoLa3RPasxhlZii45Hdm27F5CgVB.QlnV5A_doK.S7egYQ
 QVw6PnohegrVmT0T3eUhhEkHo9LCBuW5wnfshT5pu1sE1g1VjjkzUyaWhHihqkYPz_hLy9K4gHwv
 Xfy8eNbOO.F2bOE3yqbTGWzOEWuDVXRY8yUqc2bSa1CWT5_U3xsmaf_R6HZZo_zvgY02FOODkHqk
 zQdR3U.UFT3IT2Vsgz8wQ43aq3zr8vWzDLaRWh5jD1SABaoML36kQsjztzwRRbZ_AlgAMGo1E_YQ
 O6Axczt3JZq6360UxT1e7TMgaIrSvozBhnBZ5OYtvLQuHSvoLOVdoByeNcfmwMdelcT46qOu2f9e
 kjpYBncC59cWoSEebeUx0TfyfN.Z9V6hBYGY31RqzSO8FyxAggmbn8mY7s9Wk3r3deVVMqy4UcqL
 ECYCY6pDngFMuU1PDzNpKL04KzjNWHymiMqbo3oT2pPLWJPYfD6dEBFigo66qTqaAhj5mEEmHR_3
 P2jGf9Wp7lAnINeFmW1XWcKC51oozr5yw2QVIO.cJ1sUKZttKtVpDf7zHzPvL_Re8bwkD29sXCJc
 toO2OEymVblGRtOI5nnaWXNkfHE_FdsdleCieqVs15Lm3lZa.bbeBLR40wwd3BJVVnFrbJCykCf6
 Hd_J9mtWSrItO_4nxcnkfidZ1ZK6WM0E6eXluSK42YD4bOssdCd_pW4NA1VOgb3cMMmquep05tTC
 aX_B.TKG2aBoQG4eNC702iWT.xM5D1S3IKAY1Ngfw1qfyayczGHO4YOM7v2IecWUSzilMnOSBSfm
 kkl_ip9c1Znn9qzJ8fJrWOcfddIHwD5ZwXChHL2vPWcCU51xCw5XJNGGsDdJXJjPN49JQA4B7eo9
 3kpxzcKKmctAgzJG7sUbchscOOA1zNimKhfT2pAwkJFXZ73x2ekCoU0e999O8lKM3ICOor6nbaQ8
 atVG5pEoUMjZY1D82rJCWiiY1q.8Eqf7de1f.i9RPI1lNeOliVbh_B6Lj_kEwRy.uAFA0M4nefPs
 _zRAnlku0v._4zBmxfLCYgs8oRI2Fvxs0zzKHLFHnDTz4GTKccNj0R.7SvrWcaapmwIH5UY6VQ8L
 AxCIqyYd8Ua.it590.srmajhUZDUAmA8pb6J1sarUO69xEnOZ0V9oND9jb7F0HCOTExjsG_Yxnfx
 EfRuyEr.dVcI_x8TGX1YPSHVz.baH6Z8rNdrWiEL9kqs.AQivmcHSl04BDDKdE6lR0WSGSjD0DQN
 OieJN0RTx6V7j3tJa2UY1o2PQTHIKDFBelAX2jxwlpKrSMKA1LpmeglcLm5rVtayL15imnGsC9Rz
 vDzIpIjTKNUUSPka_331hJNE-
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: b808cf59-7841-42c0-a592-b263c8902e03
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.sg3.yahoo.com with HTTP; Tue, 22 Dec 2026 05:43:13 +0000
Received: by hermes--production-sg3-5ff9d6888d-46797 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID c2433d5a2063a9d5ae71f214afbe0e8d;
          Tue, 22 Dec 2026 05:41:11 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Roman Vivchar <rva333@protonmail.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
Date: Tue, 22 Dec 2026 11:10:59 +0530
Message-ID: <20261222054106.34228-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <78485f6b-4af9-4205-8a2c-9a5d29cc6c68@collabora.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com> <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com> <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com> <78485f6b-4af9-4205-8a2c-9a5d29cc6c68@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_214316_988625_A43AF0DE 
X-CRM114-Status: UNSURE (   8.04  )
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

Hi Angelo,

On Mon, 21 Dec 2026 13:01:51 +0100, AngeloGioacchino Del Regno wrote:
> Roman, you got it mostly right - and I can confirm that the
> mediatek,force-vbus property is a hack for making right the multiple
> wrongs in the downstream kernel.

v2 [1] moves this from MTU3 to the XS-PHY: MTU3 only sets the PHY mode
with the role, and the PHY forces a valid session in host and device
modes, and an ended one in OTG mode.
It still has mediatek,force-vbus, on the PHY port, for boards that don't
wire VBUS to the SoC. On this one only the MT6375 senses it, and its
TCPC driver sets the role switch.

What would be the proper way here? I could drop the property and always
force the session from set_mode(), but then ports with VBUS wired would
no longer use the real signal.

[1] https://lore.kernel.org/all/20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com/

Thanks,
Venkat

