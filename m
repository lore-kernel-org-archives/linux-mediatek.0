Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768D0606A6BA
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 04:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Euq3LGg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pbEgmM3S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=; b=4Euq3LGgdA4lW/
	vRGljL93ONydPueXkDe2//JqoGY3/yosVnKraheD5rTqEr52rmogCV+Uo1ZcaEDM+GWM1Yw7JYtZP
	5FlauFSIreXgMguGXlUQ4cF97AfVipjav7B3OvvZEOldZQj2f5Mg7qxJqiTiCyArtkfqrvAA9KyJs
	mlQyCd25DQY5d61BDBQX/1zsxXTumKCWAvcNPKjNwFhvBUTK3g+sjYvbjBMBxLB3apgrI3h6d3upX
	NvByvYtosm55djg31YocQ6/Z4XW0b4pRUo6d+lUEleg3OeVYlhD5Pnd3eZk9BIwMRD8t6zzHiL3t6
	rySrBEwea8BI36N7piwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF98-00000002VbB-446E;
	Sat, 12 Dec 2026 04:55:47 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF91-00000002VTN-1Rce
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:40 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f03f3631b2so8493415ad.2
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 20:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051338; x=1797656138; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
        b=pbEgmM3SYOcTHoThRZgqSsIN9/05jmX5qAT1uTvYBIVrTjVyhscOYENpQM9i5HXv6b
         rQY8hKZfrVAuZxgnymIsAzOA8Y47iUSW/sjiaHhkcxlhZClVkGD+yYXSB+CuaEqAVvfl
         XKj+NgQPZBt+dP+fz1+YuQcggQ1rM8z5uE2uJ/xGx5N5C98Z6YrRnA0SkVvgjPTChE93
         fnrOC0LfXWLTf15c1QO1XndyXUQ2XhIJixZbEvHfL7mBbzciRgd0RV4QJ8ZYHJzMpBFt
         VKJpCCcbfRhUuU4RdWpZdAKAABdql7T4pr0iO2faaoH7wp13DhaqDYleGNestLzRO3Ty
         w+RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051338; x=1797656138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
        b=H8fI/Ol8KOZHTMeYP63QoY4nOXmxFJ/WZgOxyyTBjRLiZbXE2qqm5w6b3vQUe4Hcdl
         V1zAUWrdCK7waxlfL0FDcpTsnyQwRHPiwp2oLyO2AcvjBKGokiZLyznwzXnVfpN0Mrn/
         inaOf/UAQB97WEh2x1tx6wS9dhntOCQ43ut4OQSl+o29YXDj5WP14JOVcdy2X5vYyFY6
         6wGTfDEi6OWBH6h9Fis18tbf10DP6BvLTEQBUrMZ2EHf/LUsy1A7wc18lcOI+FVtn36t
         1YFuhIrLQuHBafkDMVRQrmCfHMmG99G04jdXz0otSfIfXxDpsQN4maeYUcu+QdiS1XFn
         RfcQ==
X-Forwarded-Encrypted: i=1; AL+hErGNsryUxoDfYmBhK8TRmKUGbbEZpjx/02Z3700wSB2lhMhHqRWaokooVDN7rnsHhUc2NfUxZc3tN2Cjaa+jmg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHk9ZpsjrQaGRnTRcw2Tp7eLiRZZXGT8B2uCFs77TUCqKE/xnDy
	1yvkI2NzdtXBLPdiDb0NnnldNcja8lpY/LV/4E7whBLLpw7QAx8KJy91
X-Gm-Gg: AZFdTZcdsDoYUNTRs66sYBG92dX9xQZ45W9lglQYmhoKpwaKmWqOnszsiOE3qc3IrLr
	1Z12Y8f4QdHXxUQlCuB95upnxxbGZdP0ri8++FmVw7sW7KXTlq2wkeuUb1y++W8sKfgPKkdz4S4
	Cu4gjaXoPtFrsZzOzziXFgRJLoKcq5XUBYs4E1NKz/Ct8nmBt0sODsRcYoeTVA6fmRCJvbSycNb
	4oelrtHEqv0UxXGCMjxESye3pmd/24mVRneAivNJVqBYDWe9bEAEwmxzguIeOLnJf2+9u0+f4o4
	TJkvikOg8+IiOwY1SXJY/6GCtt3x+IG4hYQ8kyvBMX1MoUSYdyxz1iLI/8e3ApOxGSHp8KulEJs
	OJ/O4R6DeXpvAqbgL+hNVszgmckpCL1aQOYGI+7RtxlF9j2uUTlfq9ODZGwqytvrnu5jiGGi1ns
	V3ZxzJqtsa2/KWeb1jdPEBQLPeNLiwKA97WUXBkl7LQRssNS8T0mJQ2ES3d5IUdd/FgKfUGsCXI
	evi4SByjuk7p0ZD2V1+VyOCieUXbC0G8z/rvK0aUJZTIhn1qX0LWQ9QPN8i88kno0lmGaolrnIl
	qEd7FpcAjmYjEXi9YKDi63uTHY0lmlM4w2tVH3zPDnEoEI9J4tuacRQUKMjJzgiyr/JknXznyw8
	CqRZ4OfrdIQq3/uvsUFg1WYjkhNJ4CD8LAjmSuRWs9+SG0hEcBwp550SIfBJy5p4E7PRaTD6NqF
	IfEIXafX0pfnG/t5W3kPdwn/q+bQ+j3v+MmtZAE6mhV2OammS5fU1kHMxqwSw=
X-Received: by 2002:a17:902:dac4:b0:2e9:7dda:bfce with SMTP id d9443c01a7336-2f49f59736dmr5718155ad.74.1797051338421;
        Fri, 11 Dec 2026 20:55:38 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:37 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 02/10] wifi: mt76: don't let frames with a bad FCS update station state
Date: Fri, 11 Dec 2026 20:55:19 -0800
Message-ID: <20261212045527.1437149-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205539_386159_0A8A45AE 
X-CRM114-Status: GOOD (  11.91  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL), and mt76_rx_poll_complete() passes them to
mt76_check_sta() like any other frame. Even when the driver doesn't
assign them to a station, mt76_check_sta() looks up the transmitter of
a PS-Poll by its address, so a corrupted frame that looks like a PS-Poll
from an associated station updates its RSSI and inactivity counter, and
in AP mode makes mac80211 release a buffered frame to it. Frames whose
corrupted receiver address matches the device's also count as BSS
airtime.

None of the contents of such a frame can be trusted. Return early from
mt76_check_sta() for them.

Tested with an MT7612U (mt76x2u) AP, a BCM4331 station and a monitor
interface on the AP that asks for frames with a bad FCS, under iperf3
for 30 s each way. Before, all of the 24227 bad-FCS frames went through
the BSS airtime accounting, 2 through the PS-Poll station lookup, and
1431 of 14936 received A-MPDUs were not charged to the station, because
a subframe with a bad FCS came first. After, none of the 23177 bad-FCS
frames got past the new check, every A-MPDU was charged to the station,
and the monitor interface still received all of them.

Fixes: d71ef28636e4 ("mt76: implement AP_LINK_PS")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mac80211.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index 92e29c089b99..e7c82cb12b5f 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -1485,6 +1485,14 @@ mt76_check_sta(struct mt76_dev *dev, struct sk_buff *skb)
 	int signal;
 	bool ps;
 
+	/*
+	 * Frames with a bad FCS are only received for monitor interfaces,
+	 * and none of their addresses can be trusted: don't let them
+	 * update the state of a station or the BSS airtime.
+	 */
+	if (status->flag & RX_FLAG_FAILED_FCS_CRC)
+		return;
+
 	hw = mt76_phy_hw(dev, status->phy_idx);
 	if (ieee80211_is_pspoll(hdr->frame_control) && !wcid &&
 	    !(status->flag & RX_FLAG_8023)) {
-- 
2.56.1


