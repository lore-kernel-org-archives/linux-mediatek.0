Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9CF606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 15:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nzmhABsR;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KjCmgr2x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ors2ZBTiJLUom7iy1Cf4CpgGWRCTzlB+nMI4WCwrHsQ=; b=nzmhABsRjLTZOOpjTgiFLMaNby
	WDG2g+YzLtG+l59zu4Fikr5BpGobOOBxZW6ZH19NKSElF5SkdsuooeS8tZvpr7IS4RRa4dHtDx7Os
	MicxXjZL/ifiSa/tCWvtaT8kNyWilKrmWdq/YNeQor5GijpfItH65t5LKe2rbihOrlEPow/pWUjIe
	p7Wq6CJ+o1W6hoedsg8LzuLizSSJYYW43SmBBMysfayJV7Ptf3ZkCd7DzGopCbYXgpBcHn9Y/wFCj
	ItAH7ou7yP0eAd6PhMsYFH5vGUc8XTiB7q0S+o3zPKzgUwSRR2syPWT0PNUvwTlNCIS851ntYa3Ug
	0UCLlcFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXgyU-00000002BsD-1H30;
	Sun, 29 Nov 2026 15:37:58 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXgyQ-00000002BrZ-3mi9;
	Sun, 29 Nov 2026 15:37:55 +0000
X-UUID: d5b31e00ec0a11f1a170bf5142e12a73-20261129
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=Ors2ZBTiJLUom7iy1Cf4CpgGWRCTzlB+nMI4WCwrHsQ=;
	b=KjCmgr2x1H+Qw9YecKY60zle24nbz2rd/5jOo/HXkzH9Xhggin6PeUxDiOMKEweahTGbwwJ4GqAnYTvaNL+9cS8j+UMDH3XPyZXXcQqy9JetQ6QEHv2GTh63DHUbEjD+wknnw8v2PpBkpomBxk0RCEYdQOPJ6jUUmVV9vRcwkfk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:f99d485f-c686-4b6a-965e-13beb5062d3e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:389f371a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d5b31e00ec0a11f1a170bf5142e12a73-20261129
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1865630087; Sun, 29 Nov 2026 08:37:50 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 29 Nov 2026 23:37:47 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 29 Nov 2026 23:37:47 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [mt76-next,0/2] wifi: mt76: mt7921: use the BSS chandef for ROC
Date: Sun, 29 Nov 2026 23:37:33 +0800
Message-ID: <20261129153735.2141924-1-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_073754_956168_13E194E3 
X-CRM114-Status: UNSURE (   7.19  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mt7921 ROC request always carried a 20 MHz bandwidth, the center
channel of the control channel and a secondary channel offset that was
never set, even when joining a wider BSS channel.

Patch 1 moves the mt7925 chandef to firmware channel width mapping to
mt792x so mt7921 can reuse it. Patch 2 fills the ROC request from the
BSS channel context chandef on join, as mt7925 does, and from a 20 MHz
no-HT chandef otherwise.

Emery Hsin (2):
  wifi: mt76: mt792x: factor out FW channel width mapping
  wifi: mt76: mt7921: use the BSS channel definition for ROC requests

 .../net/wireless/mediatek/mt76/mt7921/mcu.c   | 51 +++++++++++++++----
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 22 +-------
 .../wireless/mediatek/mt76/mt7925/mt7925.h    | 11 ----
 drivers/net/wireless/mediatek/mt76/mt792x.h   | 12 +++++
 .../net/wireless/mediatek/mt76/mt792x_core.c  | 21 ++++++++
 5 files changed, 76 insertions(+), 41 deletions(-)

-- 
2.45.2


