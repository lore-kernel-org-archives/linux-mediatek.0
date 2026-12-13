Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8CD60716C5
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=myT1LHSN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axjI42kp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+7lg34K8KZwYyFLmFxEMtsx9lx+yBWe4St+cTcajqoQ=; b=myT1LHSNHAcP84H+whNqLl86ml
	me2sxs/852grwx6XolWjBRgbnrNieFdIq3q6VThCmCQAjgSafXHZ3D5ad6hkQ9ZFtQ38Z9akq6+f6
	Z8t6gVvmuLxY1tESqcc+to9LCNQJOn9y3iE4DUxRyvGHARZWwB73ro1TuBxjDW/7UeFIGh5Mb6m+l
	z90AHOV6TWeS5r+gyXxvvQNyXyJjI2PAire9QnzBbZfhrHM3z/VFmDK6NCCrmlNvSaD1GPdStzFci
	q9bAtDUfd226nJMsBvUKMV5E0q3sntWpmkPtg0K77pT+gJW9UrzOgK3nrNfxjgfp2Gr94g2xjO3Kj
	6TOhJNog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf3M-00000004D2v-3pqB;
	Sun, 13 Dec 2026 08:35:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1l-00000004Aek-0aLZ;
	Sun, 13 Dec 2026 08:33:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D8E861411;
	Sun, 13 Dec 2026 08:33:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150832;
	b=tGHk2olvYLNEOJj/NtZL8eRCBMzoKbqZaFQhIp4tvrb5OS1MXXZt2dnQEG/QgkwU2dgJ
	 FsR02tgaKkemcu354+IXC/rXc0i4BJdke6UJrsitwjY5nvJwV2ND+Zqydb11xBarC86ES
	 lsuw67ahvHl28q65ZWHI3BSp1wBYxYXwSzHjtjQwL6YcXDmu7vGhRupKtqwKgLNix46AV
	 RTgRGojwnlyCOR7s53oW/fQHAC/MRubwSycBCfmB9FvlOnqkSTSqSHgxvNTmsGpHDi9LX
	 JdWyfzJekZIKkEbsAKoVRjAJomyabjqv3HUo44SHesTlYQlX4vZYhu1ia/nyGigRpVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150832;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+7lg34K8KZwYyFLmFxEMtsx9lx+yBWe4St+cTcajqoQ=;
	b=xRLh9awyGRFcgR4DZwTGbyOyj9+YPMSsidS3++8gZpkWo7cd0g4ug/3MxZREkmDDOdMw
	 zXOWTGA4LCPyUBdjYECESwPYAegIAZfrjrXWYiuYefaJvrFrskvAdlAAngt/VIg0F/Kke
	 8C9YWj2THk1lT7vrVTEz2fDGUUKlHYb3+KWHy4qQ8YOZnn5i70MpB0l6qWgYdv5AEtoQC
	 ArXlJsI/6FimiSAKpRM2RdnxkapmSBXXYlazp+D98zwyOKq8RPttWJRElI1DzrheVAv4K
	 XNPm4aUdY98VIX7VF/2NqHl9IZpK/mOIV7q5zkmVCeVPQyGZWyP8wjoo9cAcrf8SKMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 63CF21F01565;
	Sun, 13 Dec 2026 08:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150832;
	bh=+7lg34K8KZwYyFLmFxEMtsx9lx+yBWe4St+cTcajqoQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=axjI42kpJyPAzM5ysAprf1nWbxzRiKCX5SEqddxG1cGRLcYEAvJp1Zd8iU1RI/dFd
	 GbznAy4J3OeMEjO/54dgeju/BXmss7pDyXjyhPjUqC5rI5SzSF4RQ7qoCG/Gf3Zoo5
	 OFZnuvzbPhyHUxF/lJn28KQCiL4ADfNNvy1Clwo3MBluM0xETYDKCZN3pMFR63fsoE
	 eRJEsGnHJh8p0dT9XbM2t+KNonw8W0XukI3bQdrEl6HeXpqAOmCJG0vG7gA8bZzqjv
	 Fr0CZyu3WKgGcHKQLWq+oDZNcm8dxHyaDvzAqxMKXVL5cM7YddUv6mnl9cH24+PD9O
	 +t1IWh1Lr2Ygg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E56BF532FA;
	Sun, 13 Dec 2026 08:33:50 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:51 +0530
Subject: [PATCH 3/3] spmi: mtk-pmif: Add MT6983 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-spmi-v1-3-1a034162f18d@yahoo.com>
References: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
In-Reply-To: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Hsin-Hsiung Wang <hsin-hsiung.wang@mediatek.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150829; l=1326;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=0RNf5p+og8BnxFITFNaRHqIeiBfg2fzsVUtBiMckJvE=;
 b=Bw95VRwhH9W5DN7obXGb2wqOiQPSjlthX31Tr3ixkOqJ9AnN2yYqjjA8CgphGmvJICNJbPK7Z
 uUGhCJ6hF2mC8Zl72mO+e2t3hLgmKvZ0XWYsmPizD4MvQJywkmWEw3S
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 SPMI controller uses the MT8195 register layout, with the
SoC channel 2 for the application processor like the MT6873. It is a
SPMI 2.0 controller with the Request Capable Slave interrupt, which the
PMICs on the bus (MT6363, MT6373 and MT6685) use for their interrupts.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/spmi/spmi-mtk-pmif.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index 067dd468f8b5..697f505aaead 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -640,6 +640,13 @@ static const struct pmif_data mt6873_pmif_arb = {
 	.soc_chan = 2,
 };
 
+static const struct pmif_data mt6983_pmif_arb = {
+	.regs = mt8195_regs,
+	.spmimst_regs = mt8195_spmi_regs,
+	.soc_chan = 2,
+	.spmi_ver = 2,
+};
+
 static const struct pmif_data mt8195_pmif_arb = {
 	.regs = mt8195_regs,
 	.spmimst_regs = mt8195_spmi_regs,
@@ -859,6 +866,9 @@ static const struct of_device_id mtk_spmi_match_table[] = {
 	{
 		.compatible = "mediatek,mt6873-spmi",
 		.data = &mt6873_pmif_arb,
+	}, {
+		.compatible = "mediatek,mt6983-spmi",
+		.data = &mt6983_pmif_arb,
 	}, {
 		.compatible = "mediatek,mt8195-spmi",
 		.data = &mt8195_pmif_arb,

-- 
2.56.1



