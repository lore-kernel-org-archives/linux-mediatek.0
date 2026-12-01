Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC633606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 10:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UhtchGow;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=G/NwwIPO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+uvc3Zb3sbJMEtaJ+k36+uGr9OQYadlWsKF+MEZ3PuI=; b=UhtchGowFT0TRL
	5csH6Yzy8y8FlFbVUBz6tJFOmvlhaz0iHu5dS/vc7rp2Dw+agd4DrhEiFgG+dQQOlGUhzY7WsTDcO
	lR4y8/ShXJgdR/+Fbga+UFy0GbFlojLqJZfgcvhu3L5E51l9HmXNyxWI0lSMcl2n2DQZLy4EUp4hP
	toUQeXSbOq7p4DiotLofbpRLSoz8kTwNnIBG53ubqtA0hlMC6yYUiROHkqJhjH8CCNCHY2rOXGJuB
	LhJU/uC8mmWcxHEDZElByrH4vhEAToXFXRB6rvUBkTWOmR3Tk+eR8vaawsS52O2OJMLPzxQ01EPXA
	Y/92Gl4M74gy/Ag61MAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKoN-00000007JTh-1ccD;
	Tue, 01 Dec 2026 10:10:11 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKoA-00000007JMU-4B4N;
	Tue, 01 Dec 2026 10:10:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796119795;
	bh=OnP87ZS2WJ14F3lYgsk8AmA5N1Ld+XdaxX2CKX2+prI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=G/NwwIPOR+fAceLEGdDNFy5Y0fmcCF1lcO3QCzKb11UEEz5vw2l55gUMLjPNvmDA1
	 9G48/mIetG1qY4K3+GBNKSpJ1n3DrV71RB37N5srvp4KsPJ9ZXm1lcrZ4568ZGyIcR
	 BYrjYFCw+e23ghQP6uj+aQagYZmDRmkVylLbdp1vzHOrG3HI0ianAl7HOXWamsvhms
	 JP8gYqjkyGXz5UsZghR2q6Yc9cSla6qnGH+83uhxeTNt9E4owepKDFV3YKr+EnuLNT
	 ikj9tdKj5LuKg58CdJqi4xdCLShuiybNqGIG6DHgTlqMgauxdsu/SpaE47bfCD+h28
	 NIEQIVx665eQA==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2237F17E0564;
	Tue, 01 Dec 2026 11:09:55 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: arm-soc <arm@kernel.org>,
	soc <soc@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	matthias.bgg@gmail.com
Subject: [GIT,PULL,2/2] MediaTek SoC driver updates for v7.5
Date: Tue,  1 Dec 2026 11:09:46 +0100
Message-ID: <20261201100951.13041-2-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
References: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_020959_216143_05E220B1 
X-CRM114-Status: UNSURE (   9.66  )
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-soc-for-v7.5

for you to fetch changes up to 51dba4c52a1f7c242e9ce73187ec69254171d77f:

  mailbox: mtk-cmdq: add mt6572 support (2026-11-17 15:26:32 +0100)

----------------------------------------------------------------
MediaTek SoC driver updates

This adds support for the MediaTek MT6572 SoC's Global Command
Engine (GCE) old ISA and for its Command Queue (CMDQ) Mailbox,
enabling CMDQ functionality used for multimedia IPs, and for
the PMIC Wrapper found on the same SoC.

Moreover, this also fixes a dereference leak in the SVS driver,
and enables multiple outputs on MT8167 devices by fixing the
display path register masks in mmsys.

----------------------------------------------------------------
Coia Prant (1):
      soc: mediatek: SVS: fix device reference leak in svs_add_device_link()

Luca Leonardo Scorcia (1):
      soc: mediatek: mt8167-mmsys: fix errors in multiple-output display paths

Myeonghun Pak (1):
      soc: mediatek: mtk-devapc: release IRQ before unmapping registers

Roman Vivchar (6):
      dt-bindings: soc: mediatek: pwrap: add mt6572
      soc: mediatek: pwrap: use correct log level
      soc: mediatek: pwrap: add mt6572 support
      dt-bindings: mailbox: mediatek,gce-mailbox: add mt6572
      soc: mediatek: cmdq-helper: add legacy GCE ISA support
      mailbox: mtk-cmdq: add mt6572 support

 Documentation/devicetree/bindings/mailbox/mediatek,gce-mailbox.yaml |  1 +
 Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml  |  1 +
 drivers/mailbox/mtk-cmdq-mailbox.c                                  | 11 +++++++++
 drivers/soc/mediatek/mt8167-mmsys.h                                 | 32 ++++++++++++++++---------
 drivers/soc/mediatek/mtk-cmdq-helper.c                              | 57 +++++++++++++++++++++++++++++++--------------
 drivers/soc/mediatek/mtk-devapc.c                                   |  3 +++
 drivers/soc/mediatek/mtk-pmic-wrap.c                                | 71 ++++++++++++++++++++++++++++++++++----------------------
 drivers/soc/mediatek/mtk-svs.c                                      | 12 +++++-----
 include/dt-bindings/mailbox/mediatek,mt6572-gce.h                   | 52 +++++++++++++++++++++++++++++++++++++++++
 include/linux/mailbox/mtk-cmdq-mailbox.h                            |  1 +
 10 files changed, 178 insertions(+), 63 deletions(-)
 create mode 100644 include/dt-bindings/mailbox/mediatek,mt6572-gce.h


