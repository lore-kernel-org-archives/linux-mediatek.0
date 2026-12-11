Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686A5606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=va2rlnOI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAboj0vr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I3jVpatBxZo2APhdKibPJRmlQMDsgaxP4oVIVMVMNas=; b=va2rlnOInhoj69Gf+K8hyJGx/C
	X+tlsu4L6QsD15T7AMpoBwe1PdwSo+Ma+r/PQS3PqZO3QOn+JxtV/uCEJsoL7kAXf3WsUaPpcjn3a
	QI7txJfYJyh461bAwlwluu5t/KBovebSQhN079RLZcGOdci7HmJivtTFp7hmftDZyj7XuEHHM0mE5
	KpY4v/6aC8gRYEIZHp7Ye88DBjbplV7aI94cgIheUys9QvH9A5SH8Vx0qduYujDFLiCGVWRZ1qPDZ
	JmcMmlOudSFNTTipOYEllfRtSqo9A1nMyVY7QIFWb4OXQusA0J6QDWMv8juUgiNrIyMad+J74yJj0
	j26RjSqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmp-0000000H3JU-0Usn;
	Fri, 11 Dec 2026 01:51:03 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmn-0000000H3Iu-2fgJ
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:51:02 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1012908c88.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953861; x=1797558661; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3jVpatBxZo2APhdKibPJRmlQMDsgaxP4oVIVMVMNas=;
        b=rAboj0vrqOyt49SHq06Egg0qyvgA3pz4nikmc8x8rI4kyFjJP+GpB+RKyC6JIsMh+q
         7Z0T5sDI+j1tzg5Fv6x4ecU1wbndcyIPUorOn2Uxvu1xEb6zFeBzFycISd/8Mru8gA7y
         KJW52sx7ReLHt5i8jlh/w7CI8agUlZ1bujhzQXLZd/gY38vMe4dehAPhix/4v+RZf4Om
         DsC4pdLINvmg5KTJKzacULnVua5jH+niapqGqdIffmmtC1kp4zx/tWP9THJS6SHZEPbC
         akmyDfSg4IuuD3q23fJoBETt/IDThQBF6XdD7cPtwBEx2bAcz9zcuuQR68YrtaXX3FCt
         PFlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953861; x=1797558661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3jVpatBxZo2APhdKibPJRmlQMDsgaxP4oVIVMVMNas=;
        b=qglGmQlWNorjKEP7VZVtJ4Kms2lwmxGjbjt0MhiV8CcVKFP2VxTbbz1E7RSps20jXy
         JA+Y5narmal5gAuSffv+HZJshFQgbR4ZebI0mvZPUzA/W7PP2E9RNHSsx9EjDlpT8uG8
         R0yLJhZupiKugRlO1VrhmaxsNVxl+wYlS8v3gSlLPTU6fi7sTLl4ROA57Pkf+Wkvqsmm
         6MEiHmeJMCmUIU29cFkxPEj60kt/+nYbw7u6J5rBGC1cYDuC0U+nv+RmQ9LflS/ZTtL+
         xNjjpRiGCOdE4bNo9lghMsrr5OSIGDrKzZMdwR5eNwvE8G8trucL3TIBaC4IsGbZlWLg
         h/Hg==
X-Forwarded-Encrypted: i=1; AL+hErEOZ9C9uPVTLnJC24FjXzhzu+z05yB/XjXxosmzjN1GvjJJXdI/7p9TYKQBIVBqjTNKywZyhXtLBY1Puy5p0w==@lists.infradead.org
X-Gm-Message-State: APuU4Z8CUsvLlo8GuD85yOK9li4EMdzeSgcT3GPoKWFr7QenFontXaxC
	83QZRGg2KrY3W9jSLFTzalvJ81lcLjM+7HDeG/6OtWsoSWaBO4Lik498
X-Gm-Gg: AZFdTZfLLI8XQj0eXmEvG7eXklJ8l+AQZSG6H8zLnELsIRjFzoKvGBlqMYZCZwSFTN4
	22u1xt1fEzk0/nwylHLENyvqBPGvGDC+AHu//EDr7nj4VTcSi6szmCJHifN/qDgfD90MWnPosmp
	U7nSmlE+uV/9WyIKB1MPBPOicLdOWNJjM8k7g4Z1jC4ga8C3AUHffIfEJVN5xGiHHBKl5p5gzbj
	Bh9c5gyPdcUkbYRPEEyEnraDCh9GAroSGIzHK2xfdV2ALpKvkIRspCfQZseou+V+iP3mTyuHbqP
	y8oosW8nz0RMvHkhXlY1B/U7BGSjnXPSgacRZ6GrgE5nauy7q0JT/I6LlBRZwykTu6c56tm76kn
	++VvQkLD87V7oU7t3V48UKk4sXv9JljNGiOlSCad6+Xmf2mmBMliicAxPrbyDLpoDOcmeJUtzGA
	OmM7KDCRl8LJwC2/Hyw8mihf7axw6NvJI9WX6mCeE4xv+U8F9zlHhcEzEtuC6+//Ly3cJ4Ybreu
	ybcpaVoWXEa+Xw13Q59l6ukpdoKSswV+j3Lm6DqzYyIictblWgVT/DqHwJ6tvlxYMh5U3LhCr/w
	BQe0muHdHOZkJhU89WzhY1Rb/Lt2zd3Mc6rC
X-Received: by 2002:a05:701b:2903:b0:144:eaa7:2763 with SMTP id a92af1059eb24-1b614db9501mr1133726c88.16.1796953860687;
        Thu, 10 Dec 2026 17:51:00 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61887ed8dsm529582c88.0.2026.12.10.17.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:00 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: mt7996: populate HE160 MCS fallback for EHT320 stations
Date: Thu, 10 Dec 2026 17:50:55 -0800
Message-ID: <20261211015055.2960846-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175101_676271_E290146E 
X-CRM114-Status: UNSURE (   8.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

mt7996_mcu_sta_he_tlv() only populated he->max_nss_mcs[CMD_HE_MCS_BW160]
when link_sta->bandwidth was IEEE80211_STA_RX_BW_160, skipping the
160 MHz fallback MCS map for 320 MHz EHT stations. At the same time,
rx_mcs_160 was converted unconditionally without checking whether the
peer advertised the 160 MHz channel width bit.

Fall through from IEEE80211_STA_RX_BW_320 into the 160 MHz case and
gate the rx_mcs_160 conversion on
IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_160MHZ_IN_5G, matching the
adjacent 80+80 MHz check.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 73d107d..2dda1b6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -1772,6 +1772,7 @@ mt7996_mcu_sta_he_tlv(struct sk_buff *skb,
 
 	mcs_map = link_sta->he_cap.he_mcs_nss_supp;
 	switch (link_sta->bandwidth) {
+	case IEEE80211_STA_RX_BW_320:
 	case IEEE80211_STA_RX_BW_160:
 		if (elem->phy_cap_info[0] &
 		    IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_80PLUS80_MHZ_IN_5G)
@@ -1779,9 +1780,11 @@ mt7996_mcu_sta_he_tlv(struct sk_buff *skb,
 						  &he->max_nss_mcs[CMD_HE_MCS_BW8080],
 						  le16_to_cpu(mcs_map.rx_mcs_80p80));
 
-		mt7996_mcu_set_sta_he_mcs(link_sta, link,
-					  &he->max_nss_mcs[CMD_HE_MCS_BW160],
-					  le16_to_cpu(mcs_map.rx_mcs_160));
+		if (elem->phy_cap_info[0] &
+		    IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_160MHZ_IN_5G)
+			mt7996_mcu_set_sta_he_mcs(link_sta, link,
+						  &he->max_nss_mcs[CMD_HE_MCS_BW160],
+						  le16_to_cpu(mcs_map.rx_mcs_160));
 		fallthrough;
 	default:
 		mt7996_mcu_set_sta_he_mcs(link_sta, link,
-- 
2.43.0


