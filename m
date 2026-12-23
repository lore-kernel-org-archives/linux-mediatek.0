Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2460606A333
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 16:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FHXC+P3C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K48HJGw8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=; b=FHXC+P3C7eKBylMSs3vDL34WP8
	ejb0XPbiwXqqCpov37kHBkUZQvt6mDhRJWSe3MVSgtECsp+T2mcP2jHhBa62ZG4IyIZDVwMNfw4ck
	mFxWHikAEdsdY/gKx4q7GMZVTT91eUdXHQOvS28otvQIl+dWjsKZVvh9wg5rPhr0hwuABEsLY5vMQ
	wd8URjS0o9hnZHqEvZ0TRYM5U0cFQtWDFZ257sq41Jn1hvfs8r0tg51OyyBc5arZ+uEPZRuEMTL96
	4OddkAYfD6yu/2+8RyRM0O0vmp5f8cUbWz4gZVjX7H0nNosfRPNGYF2WlFtekvTn3TKM2288PwTJ3
	EjHh6FlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPF0-0000000Do9M-1jNU;
	Wed, 23 Dec 2026 16:31:02 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPEy-0000000Do8e-1Dn3
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 16:31:01 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so1172612eaf.1
        for <linux-mediatek@lists.infradead.org>; Wed, 23 Dec 2026 08:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043459; x=1798648259; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
        b=K48HJGw8A5s2d575sxNwIqUwFOP39Ujy8Tcy1cd9ZvuoBRVwYt0igDKkw5yDfO7f4b
         2z+PscVaqiMiXg2vjSdfgQaCTSllmZHZdzdZ+u3NLHFGTrxUGeM96u1eALgrpu8VxeRD
         Hf2EpO5Iv6o0DSKY0SID/ZQ19UHo0M4wd0F6qQPuteXEZ91daiUjZ0c/P+TTSLWXVtWT
         iNpvtriut5qRKYMpyudNZe+1s+Vg0BdkCpEKjibpWKPJ5HKiQJZ+Mp3MlwxjSU7rn86G
         QCKGTbefQ+JlHjzeHxVAWgt70rrb4X1TrsPjV9xFH47X2d0LpJ8FJmvIe8bEGot0HohQ
         ExAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043459; x=1798648259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
        b=SO+63Fq/KCnyqZEjyWD6SgfRuyYO9XDyySuqMpq8wtvDRxCoC32sWPJReBGgI9QGLS
         rDduThwKBZ5KP94qDKpwF28ZvRdvu1YBdQwx5W+gkkd65jEJprlmHb//YNpYQ1R/qhCI
         MBEkkpjKl2M8+538hu1/b7fqiaFvGIPTarJXTxqaC1x/bVSifsBWvxH7Xw63/b4pyy3e
         Ii1Vqp5np9neUTtEExdtwq/YK8GvVJFynlHBOJp/eZ0O/az1rQkWtQdjg0dgMbHdW2zc
         ESLzjuqIQKRqXbEfJ+GKFpydfr8+ltkr0DeT4/wnDTWO+4nfil9ev1v5OeNf+YexKJ2P
         az2w==
X-Forwarded-Encrypted: i=1; AL+hErGiokialIeonyz66oYbKB08qoVsZVHPKy/Ksa6tIR+1oS2JrzCOD+xwXiOYqBvBhP5N3e7oh8KwWhukTEgflQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHEdOMNp9FbAThrULGtLrdMrlSQsXCS+ImTgKXWFZ5Pq46MCmxQ
	Dx3aKwZnkwHVXfu3axuE4yrBQpeajD54rZgI466ikzdWPsVlT0MYbAjk
X-Gm-Gg: AZFdTZeKA2Nrib9XKv0LzCMPe0aiPkNFIBfgkl6kzFUZrA7brQFsCC54DxRx98aRyGv
	UQOZCjJ2zdccGoUTBprG5G7h4V0aEYtDtTqVNrE3fDlYgrjWb28TTVn+uM/wyOTl6RG9DvdHGCT
	1ED9XAT6CbStMcmFh9zlQQQZCuChLOOa7aVju8MUKVhYPuxchoST5ahRRahmHpS/P2fkZ84vxgB
	1It0ozDXgx8jrA/cG33j6ZU8fr1fwY9on46iVmLvoT2LkXhOxsTKeEsgXJJQPQlFvJu5MLWB4KA
	eBye6VxzAcT2CabE2+DEf8ZPeZCZG25eHqQ/228kbLgwms3WO9ptyr9m+R3FgY2AONH9S+N6wHS
	LK1RDQZIQ3LeE0HDx9q5QA9tdJW0IVksP+WIXdlHIIpa3myv9KV6LgmutfSH/YGZd1P0jTBCoDL
	fXSOsI/rnV07jKqTMuMMVaKNHFFitoNqjoEVcXDi0XuJtwaMQg5iszbHBcON0p1l6+kRPuSNrxL
	1lWLLe4YgO/Y1gFCa24jwsT6BErt3+iIvywVtzqIWE1WMI0Trw2L2RuzljEhNX/X4EjkT/v5mRA
	x90Wbzig991fCY0ngEz+JfzeY0k5SYmKzN0kIMnrEWFROYxzN5+hH4ehI4AHWs31AL8lr3U0YoB
	Xmh9I6w7DxvIBZONzOcdkOMmLwCwIOInxgcna7S8=
X-Received: by 2002:a4a:ee0a:0:b0:71c:8173:62a2 with SMTP id 006d021491bc7-73abcd629camr4284977eaf.1.1798043458807;
        Wed, 23 Dec 2026 08:30:58 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm7801851eaf.8.2026.12.23.08.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:30:58 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	Javier Tia <floss@jetm.me>,
	Leon Yen <leon.yen@mediatek.com>,
	Hao Zhang <hao.zhang@mediatek.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Nelson Yu <nelson.yu@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Rong Yan <rong.yan@mediatek.com>,
	Quan Zhou <quan.zhou@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [RFC PATCH mt76] wifi: mt76: mt7925: add max MPDU len to the EHT capabilities
Date: Wed, 23 Dec 2026 16:30:29 +0000
Message-ID: <20261223163029.3460773-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_083100_337876_D2992036 
X-CRM114-Status: GOOD (  12.22  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7925_init_eht_caps() does not fill the Maximum MPDU Length subfield of
the EHT MAC capabilities, so the device advertises the default of 3895
bytes there, while it advertises 11454 bytes in its VHT and HE 6 GHz
capabilities. On 2.4 GHz, where the EHT subfield is the one that counts,
a mac80211 peer then limits the A-MSDUs it sends to this device to 3895
bytes.

Advertise 11454 in the EHT MAC capabilities as well. mt7996 has done so
since commit 1816ad9381e0 ("wifi: mt76: mt7996: add max mpdu len
capability").

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Not tested on hardware: this assumes that the device can receive MPDUs
of that size on 2.4 GHz as it does on 5 GHz and 6 GHz. In QEMU, a
mac80211_hwsim AP that is given these capabilities for a new station
limits A-MSDUs to it to 3895 bytes without this patch and to 11454
bytes with it.

Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

RFC because I have no mt7925 to test with. Can someone who has one
confirm that it receives MPDUs of 11454 bytes on 2.4 GHz?

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 8d591f265260..29ea538c07ef 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -177,7 +177,9 @@ mt7925_init_eht_caps(struct mt792x_phy *phy, enum nl80211_band band,
 
 	eht_cap_elem->mac_cap_info[0] =
 		IEEE80211_EHT_MAC_CAP0_EPCS_PRIO_ACCESS |
-		IEEE80211_EHT_MAC_CAP0_OM_CONTROL;
+		IEEE80211_EHT_MAC_CAP0_OM_CONTROL |
+		u8_encode_bits(IEEE80211_EHT_MAC_CAP0_MAX_MPDU_LEN_11454,
+			       IEEE80211_EHT_MAC_CAP0_MAX_MPDU_LEN_MASK);
 
 	eht_cap_elem->phy_cap_info[0] =
 		IEEE80211_EHT_PHY_CAP0_NDP_4_EHT_LFT_32_GI |

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


