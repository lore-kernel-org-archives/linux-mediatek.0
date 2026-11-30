Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1A860A260C
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 17:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l6D2i1Hx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N99uFaed
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XP/8CXQu0utb1jD0sMEfMiD9oFgvQLWv21zOG0HmzsM=; b=l6D2i1Hx3z37Pt
	Q2VQbGJUkRs+2Bi7I40lQnzMGcfIQf5PS+aQ1hzIbwoL0TghkNpyhtPMIIFww8zrckLdeWG+CJqLq
	5x4BCgVPXa/r1NF+97fjgKMa8J4zQouiP/IMftWBT41YHWfUXTa4GjO1B05kdWK4OOl7MGJD7E4Hb
	YBqFFAgMNZe1TlJ5sIb1VEr5u+8XA04jFy33E6IK1Is87G5Lu0ZarwkjG2A8qqB9cF9yyAjBzEfQs
	amL0fl3ZHTZNbiLXbILExnq/Sat+Kh2wM4HrTOFBsv8yTuKv8+CyjeZzNcrmRT9dQUWdsJVLX2Pps
	ToNHsjbJpluTXL38barw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Gj-00000005Tm0-3fl8;
	Mon, 30 Nov 2026 17:34:25 +0000
Received: from mail-oo2-x00.google.com ([2607:f8b0:4864:31::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5Gf-00000005Thr-2svX
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 17:34:22 +0000
Received: by mail-oo2-x00.google.com with SMTP id 006d021491bc7-71b2862dbeeso2106965eaf.1
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 09:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060060; x=1796664860; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XP/8CXQu0utb1jD0sMEfMiD9oFgvQLWv21zOG0HmzsM=;
        b=N99uFaedRULYNe+y27uPjZHKZ9MzTNMEcnfIJ7hyB9pHmTb6MAUzqBb9NhiqeQ3J9U
         0dV0dBjGzbJVcT3M4EE10WGPIMaHUcQYpysHOshmrAWlPNVOMIWQMQRh+LOi4rSrVZiv
         GrozR5VldaliaVSotBvfoCz3Xva2Xe+MQsILqdNUhnuuNpOtqwPNpZ03WfayAX1LmJyI
         jSls9bbCF9zP/CRPcOzrEkjptwBDKP0zeeHZ7bkPttUniMG0izvQj0ckjmG0z6deetl6
         aqmKjR3xxJuupJC5Ue9zwTR6ZMw6/tFoVaJEWNhuTOiXscNKXpEGg94rC3plQuTeT3Ao
         oWVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060060; x=1796664860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XP/8CXQu0utb1jD0sMEfMiD9oFgvQLWv21zOG0HmzsM=;
        b=CgZU3lRdgFE+wUqHaRhEatw2Ob0hZWFCmL23myNOh/FlzTqkr7BpqZBfSmd4iyT/QT
         GcuWZjfawRlODnUvh3xIclHfguYTA7MPTinvtbVODx9duQ2PY+G7r91YNKbOtQahOc97
         P0JcQmzQ1RyBYMPoK5hbRl6x1y1C3N0t/IVeFJRDgDA/vzRcTfar0iqLyyIEO4G+mn5d
         bO5ggzFW3HrdzPSSBm4sRcuutxh2kec5MohO603i1xJnSgaBYzp2U6/LayZRHhdeTZ6D
         zQvdHJmgvBG8BjHBa3pgxcSksCvB6BtsCGvf3TwODW+tKaGUd1U997/R9gQtDVeOPZUS
         SjBw==
X-Forwarded-Encrypted: i=1; AL+hErHTWMKIprRdVpCVvzcfyPuPkTs9Zcm4IcXuGWmhvCMaUims3VVIk6hZ5HqrxDPV2nprKIokTasbkgw1Xk86xw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/e+NWvU50s2GzW7quY1pvH6sfcV3F9iIj3VBECiJBzUaM4qixh
	rirpyy1zLydYhpK5na3lVvdTUge81cpzR20FILoV1QDECu14ALVzeU2/
X-Gm-Gg: AZFdTZfojNQsM/D7D+2885FCX3CT+pJVeZb9UZMPoC6y+purFy7xjgEP4qXk4nSvj+J
	3dfCu3HvDdA7CJQ+3Pde+ZtzzoBZ4q/xnC1c8AcDAharrvMCXq/Zsp/ampDVv35hh3E9sfANKYy
	m0Tml83QLkZAC+1PCNwAu51vmcYEWUXoGphaWqtRS0JWSulLo6KCDFcelBlmEVjmUTiHESQ7IXx
	ZJHspX1BglQVXoCHIj1K0FNun/kbss4Vx4Vwwi9Jt13A+mwMhy6UWuhhsydZ4j61PVbvigWLS4q
	QKyeNc6hNumNJctqg/uZKteRSw61Yytow5Eyd2jAcNWjkFgmEwIBOmQFkXEVHupNV5LCS+HSeQi
	vO1bFbbkXJJD8f+/HrZ/ZueAkuZM7aiew0QKe3yhagl9ZsQz6poSLB7mw+nGix4K4+dbl2JJwJb
	0u8IXEADZTG1paC2z8rxV25PM5cC1oeCh8tiIJkiWnq+ddk0YcTnXAnSgc7cm2Vfm6pJFERrj55
	A5HzWh9u1poN3SsweKpgtZSQfzvs9tHuEiA59r6PqVFBn2HuMLrSVYUtVqbkWiFjs1YaNgIgnJG
	PGXIcA4K9UzhDAY50BJpvRs0eGXT63vi6DbcC4AWZSd7gZveh/Udf5cOoT9Sr4TT4zl2BDdLRbU
	OFLS5gukkDgDeNG3rxEFnKpqRxe7QU3a0Ttl5jOUa9w==
X-Received: by 2002:a05:6820:1518:b0:71b:78f3:1e84 with SMTP id 006d021491bc7-71b78f321a8mr16734044eaf.45.1796060060466;
        Mon, 30 Nov 2026 09:34:20 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:20 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:14 -0600
Subject: [PATCH 2/4] wifi: mt76: mt7615: keep the other-BSS beacon drop in
 rxfilter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-2-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=3931;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=o5QKTfS/cbN/eXiYC8vT2uYjsMZcHE1ZRW77fsS7+18=;
 b=2bhPOoqHvrBkFUk1Vb+bc0HmBzPOQV4hFuB90tzx4CvFyyWXvcJeMZbs01Zp1D9lbjrxNWm5S
 AcQXPEOTRAABB8pw2k1HpFq90zQaWhWryCyewX6OC5Qh/2NoqkuGzwj
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_093421_816708_3725EAAD 
X-CRM114-Status: GOOD (  15.27  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7615_mac_set_beacon_filter() sets MT_WF_RFCR_DROP_OTHER_BEACON in the
RX filter register when a station interface associates, but not in
phy->rxfilter. mt7615_configure_filter() writes phy->rxfilter to the same
register as a whole, so the next filter update clears the bit again.
mac80211 calls configure_filter right after association (the interface
joins its IPv6 multicast groups), so in practice the drop is never in
effect, and every beacon from every network on the channel goes to the
host.

Since commit 7124198ab1a4 ("mt76: mt7615: enable beacon filtering by
default for offload fw"), mt7615_configure_filter() keeps the bit as
phy->rxfilter has it, but nothing ever put it there.

Set and clear the bit in phy->rxfilter as well, including where a
beaconing interface comes up. With the bit now kept, set it only while
the station is associated, so a disconnected station does not keep
dropping beacons, and clear it while mac80211 asks for other BSSs'
frames (FIF_OTHER_BSS or FIF_BCN_PRBRESP_PROMISC), as it does for a
monitor interface.

On an MT7663 SDIO module (mt7663s) associated in a busy 2.4 GHz band,
MT_WF_RFCR read back 0x001ce302 (bit 11 clear) and mac80211 processed
about 300 beacons a second. With the bit kept, that falls to the
associated AP's, and the SDIO host's interrupt rate when idle from
about 6200 to 3600 a second.

Fixes: 83b9f42aea98 ("mt76: mt7615: enable beacon hw filter for runtime-pm")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c  | 17 +++++++++++++----
 drivers/net/wireless/mediatek/mt76/mt7615/main.c |  4 +++-
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
index 3d7128cdca8b..53a5cc48da6e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
@@ -2277,14 +2277,23 @@ int mt7615_mac_set_beacon_filter(struct mt7615_phy *phy,
 	if (err)
 		return err;
 
-	if (phy->n_beacon_vif) {
+	if (phy->n_beacon_vif)
 		vif->driver_flags &= ~IEEE80211_VIF_BEACON_FILTER;
-		mt76_clear(dev, MT_WF_RFCR(ext_phy),
-			   MT_WF_RFCR_DROP_OTHER_BEACON);
-	} else {
+	else
 		vif->driver_flags |= IEEE80211_VIF_BEACON_FILTER;
+
+	/* Drop other BSSs' beacons only while associated, and keep
+	 * phy->rxfilter in sync: mt7615_configure_filter() writes it to
+	 * MT_WF_RFCR as a whole.
+	 */
+	if (enable && !phy->n_beacon_vif) {
+		phy->rxfilter |= MT_WF_RFCR_DROP_OTHER_BEACON;
 		mt76_set(dev, MT_WF_RFCR(ext_phy),
 			 MT_WF_RFCR_DROP_OTHER_BEACON);
+	} else {
+		phy->rxfilter &= ~MT_WF_RFCR_DROP_OTHER_BEACON;
+		mt76_clear(dev, MT_WF_RFCR(ext_phy),
+			   MT_WF_RFCR_DROP_OTHER_BEACON);
 	}
 
 	return 0;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index a7ffb3af9b9a..cc35880bef92 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -255,6 +255,7 @@ static int mt7615_add_interface(struct ieee80211_hw *hw,
 	/* a beaconing vif wants other BSSs' beacons and no runtime PM */
 	if (mt7615_vif_sends_beacons(vif)) {
 		phy->n_beacon_vif++;
+		phy->rxfilter &= ~MT_WF_RFCR_DROP_OTHER_BEACON;
 		mt76_clear(dev, MT_WF_RFCR(ext_phy),
 			   MT_WF_RFCR_DROP_OTHER_BEACON);
 	}
@@ -539,7 +540,8 @@ static void mt7615_configure_filter(struct ieee80211_hw *hw,
 			   MT_WF_RFCR_DROP_UNWANTED_CTL |
 			   MT_WF_RFCR_DROP_STBC_MULTI);
 
-	if (phy->n_beacon_vif || !mt7615_firmware_offload(dev))
+	if (phy->n_beacon_vif || !mt7615_firmware_offload(dev) ||
+	    (*total_flags & (FIF_OTHER_BSS | FIF_BCN_PRBRESP_PROMISC)))
 		phy->rxfilter &= ~MT_WF_RFCR_DROP_OTHER_BEACON;
 
 	MT76_FILTER(OTHER_BSS, MT_WF_RFCR_DROP_OTHER_TIM |

-- 
2.56.1


