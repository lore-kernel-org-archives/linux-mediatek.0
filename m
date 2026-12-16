Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B595B606A322
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4p/jpy3l;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=jhvWikIp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iLY/jMuGvG1Kj1CXVbMcMOmba/43KVeJGtOSy/0XGDE=; b=4p/jpy3la534q7JtT8+iFU4k8p
	BQebikGWUnDWWz+WjBFzJEjDre3fFWee+pjR98wjXbs6fHUb7aqbHE1l9jz74EVleRwnMawTZXbHV
	dQx7kXTLG1zcsGcgaGEaFMZsTMG+Aoh+aU6ugqumBDMHmr2D1yCYj2zPI9F/itjykTDTk0wL/DeIA
	+fdZ3kglFHU7AZ2zdf9oNwYRaI/GTpeR4KNb4vd9aRnq49pMS5PegwHqBOlCY9KP4guteX38QTzBo
	ebMOX6gFIm4qO7QWB8AonluSAGw24v8j/bVwlJRKyoGL6sFPXqFcHR4IwKqN2QuUzU3cvxK6Um95w
	mNxmpuOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdide-0000000CjAu-1Llp;
	Wed, 16 Dec 2026 06:37:22 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidb-0000000CjA7-2HZa
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 06:37:20 +0000
X-UUID: 2132b06cf91b11f1a36277631523a8d6-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=iLY/jMuGvG1Kj1CXVbMcMOmba/43KVeJGtOSy/0XGDE=;
	b=jhvWikIpvrUNQKlL0745JcKDx4/AgHFUvfIYRQNwYb33cgCb9+YGU/Q81/jWwHoPcO2DWpVu4CZeXeczrjINcIZ0RY6ZKb4hY861Hf9gyXX4kU94bgm0JNkUrD4l0Pp9mlKhy8owarOn/nBX10NiPxgX5cylB++7Arga5OckJlg=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:76dc0c2d-b01f-4794-8b18-d54c335ae32d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:c675dccc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2132b06cf91b11f1a36277631523a8d6-20261215
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1011770361; Tue, 15 Dec 2026 23:37:14 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 14:37:11 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 14:37:11 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <jared.huang@mediatek.com>, <jb.tsai@mediatek.com>
Subject: [PATCH 2/2] wifi: mt76: mt7925: fix ANT_SAR command layout
Date: Wed, 16 Dec 2026 14:36:33 +0800
Message-ID: <20261216063633.1084132-2-jb.tsai@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261216063633.1084132-1-jb.tsai@mediatek.com>
References: <20261216063633.1084132-1-jb.tsai@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223719_594585_217AD4D0 
X-CRM114-Status: UNSURE (   9.48  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jared Huang <jared.huang@mediatek.com>

The firmware gained a fourth control dword in the ANT_SAR command,
moving the per-antenna limit table from payload offset 12 to 16.
mt7925_ant_sar_tlv still describes the old layout, so the firmware
reads the table four bytes early and the last four 6 GHz groups of
each antenna pick up the next antenna's entries.

Signed-off-by: Jared Huang <jared.huang@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index eaf5389c3528..c3af6f024a3d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -584,6 +584,9 @@ struct mt7925_ant_sar_tlv {
 	u8 rsv2;
 	u8 limit_type;
 	u8 alpha2[4];
+	/* FW DWORD_3: must stay to keep sar_limit at payload offset 16 */
+	u8 lg_mode_en;
+	u8 pad1[3];
 	s8 sar_limit[MT76_SAR_ANT_NUM][MT76_SAR_BAND_GRP_NUM];
 	u8 rsv3[2];
 } __packed;
-- 
2.45.2


