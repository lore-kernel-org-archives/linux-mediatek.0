Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EE260A261C
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VNrWWbNG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Of8ULvaA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x5kVuTZtc7tIiB96rGU3AzYh+whRSd0x66HCqC9b90U=; b=VNrWWbNGkj0LSQ
	/NCjnPCqFFfCAaZqJPMLt5HXBtx6UFwpc8pU8NZGSZIR5z2ODX27pyeCz4Kkv0ZaY8qz5k956OnPe
	h91/8MRU9NmBQQ1HPLXkJBK9v7mmyKQZINEcQmGIakSTpnJlbL/3ZcETzNNdjv8dwCz3qn4thwYZ/
	VfjbS8X9FONNKdaMckQrbrspA3lB3+LbsNuAKJFHNFdUKFo/wUMpzVNKeU7aGjoaZeNo3jqHnuEzj
	Xyb2IneDgVTXqX5Q4ByUwBDhrbHTmvB2AWCkAMQ5/KrX0iX+zw4YRjA1woP+nLoLRAq0ucpWKa+qB
	VoHBtFR4qunZAlEWmIpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4b-0000000Gxfa-1BQr;
	Fri, 11 Dec 2026 01:05:21 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4V-0000000GxY5-0A7P
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:16 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so29049a12.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951114; x=1797555914; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5kVuTZtc7tIiB96rGU3AzYh+whRSd0x66HCqC9b90U=;
        b=Of8ULvaA+zJiRtZzfKvczhOfW0An04PdnVHU9P8M5pn1zys6ab7jwZD/6x+1EggA6w
         Zb77VXHZgIBHKjipEJPEBvoVW+9sgq6HhId48BpmLOEeiqVUg/QvK+uIaKlwWIFEAWk3
         cOfL8iMMBoKOAXz0W2DCMgBUDROMaQnGm+SqlkbOFolbn5Cd5O7Vo+8z1BmkYWzjcbmv
         FKQhe9d9KpKiOLslzrajKPrj1xnR9cSqaAnPDi7bld6wnP6FKQjGK7Gfp/tsE24chWpE
         +stNiXJ8BqG3pj9hnUT/W+X62j0HZrCuzuRxW/x0c+0k92zgEtY75ROnt3bU9CGcvF4q
         sOxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951114; x=1797555914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5kVuTZtc7tIiB96rGU3AzYh+whRSd0x66HCqC9b90U=;
        b=LeKnf1Q2Z3U0V05PFircqqgfk7DJf3uNbZaCsAGHOEKwrCWpdNGDUFMX89KFl1qjhT
         FgJXmZlU4qU40uFdQaf2V6QjQ5jg0i2JXE7eCSGu7FLjI2E4nPy/qIrbRw6963Qj1/1F
         rAykc8wzYy8C8J7XD6hiKU7UQey8TjrFpIGiOzWagnaj0awl/Z92iqa0pBSLeZjbYLjO
         v1etMPRnepAYQY5MO+hAESNWi1J4J8iQ4/f1BosMrR0IhaWwud4Yn+ORr1N4h0olIRx+
         Z243HIfi28xOf4RIojuUcsfqpjiJVgjCUSkjSNBgU9LdNjxGDKV+qVQh68MOBWMtx1fA
         RFGw==
X-Forwarded-Encrypted: i=1; AL+hErEr/tKf0tmyci2yHgl/URVAD6NSF+Qr0PQo8yJNj52PD7uhn4WP1tA3pS6IdngyU4Qt3R/0ysXDGXKUYW6+1w==@lists.infradead.org
X-Gm-Message-State: APuU4Z9HDB5aXl4kMLntvzA1z0x4GhqaPuQ/iOkoYJ/xboP/UeWiNzRG
	V/tilp0dV5CjG6SmiKe3rwVkCrD07LPgt4pAzzJt6tclA1ELAC2bZo4G
X-Gm-Gg: AZFdTZcZLT0yeUo7JG328Nzh99iK/gU/9Tf5G9DQks3K58mO/CmUSQhmvlBfhkyFLti
	GRLKoJUJ5jp9XQFNt2cEy48d9gOx+VV9Xd05aOFVOMXh/Q35naOgOC5J+wdjnntYSHOJTZu/OfL
	CW6Xptp/5aZEAgMPkzdUYUipfG2xWv80zltjK1ACIWboOh/x9L3x1dkVW2rG3uC0nwZbkE78F/T
	Y2/KodKdF/PDjLALY79DylX0xPr+RydnJiL4DpjAv/fNMUAYr3smflGFjmv0zDmvhbQBzk8+0hC
	4OybBcNfYXGDYH25eaW6xN8aBfTCPxH4LkS96bf/VrMduBdps9TD0ROo4Pl5eJGXyHwJDc5ZZEx
	VeuizREMApediCPu9/lwhwF2pj/i+cOt3nuBPQ7eRF+jBqTl1409TKzJR0cJqSbr62s529jfXwT
	OEvaN2jmEfmakg6lg8WoaeuU9WkGLIWzaaxnXmhBaof3RgHZYoy6BkdaSxElZ0HlfmHEyuYvL7x
	Y7jkp85Ma6GYv5imPagTkD/pr6QxOfTSn9ZrX3loZ9zQLdCLXBls92kYcFqMrQFuW0ofxA/4EEG
	0VN182OwYSXIOkDwBhcujy9kk+rEy4v0Q7q97gotp+Dj9jXLrvG3VNSV/hdY+wvw61BwiG4kJEo
	NCaEQZlMqn/cOJwvEhR/qaDMyvx1i7O6Wy2KdJZx8zYt8LacFuhxiQsIktj/DuzH410EE8HmsvK
	sAXje/jZqN4UWbNjVtF4EsXfb4FGpf8rL7DmP8iQ==
X-Received: by 2002:a05:6a21:3b94:b0:3eb:9c9f:8b8e with SMTP id adf61e73a8af0-41f346b73f6mr800017637.92.1796951113898;
        Thu, 10 Dec 2026 17:05:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:13 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 2/8] wifi: mt76: mt76x02: report TKIP MIC failures
Date: Thu, 10 Dec 2026 17:04:59 -0800
Message-ID: <20261211010505.625785-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170515_307839_ADB7CA87 
X-CRM114-Status: GOOD (  15.08  )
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

mt76x02_mac_process_rx() ignores the TKIP MIC error bit of the RX
descriptor, unlike mt7603, mt7615 and later. Report it with
RX_FLAG_MMIC_ERROR.

That needs two more changes. The ICV and MIC error bits form a two bit
cipher error code, and with both set it means that no valid key was
found, not a MIC failure, so report a MIC failure only when the MIC
error bit is set alone. And since commit e6db67fa871d ("wifi: mt76:
ignore key disable commands"), mt76x02_set_key() leaves removed keys in
the hardware, so that frames still queued with them don't go out
unencrypted. A station's group key then stays in its shared key slot
after the station leaves the network, and the hardware keeps decrypting
the broadcast frames of the next network that use the same key index
with it, even when the new group key is a software one (CCMP-256, GCMP)
or sits at another index. With a stale TKIP group key, those frames come
in with the MIC error bit set, and two of them would start TKIP
countermeasures: the client disconnects and ignores the AP for 60
seconds, on a network that doesn't use TKIP at all.

A station never transmits with a group key, so its group keys can be
removed from the hardware without that risk. Clear the shared key slot
when a station interface's group key is removed.

On an MT7612U client of a b43 AP, over WPA2 networks with TKIP, CCMP
pairwise with a TKIP group key, CCMP-256, GCMP, GCMP-256 and CCMP in
turn on the same interface, no MIC failures were reported, and pings
went through both ways (TKIP loses a few percent with this b43 AP, with
or without this change). The shared key mode register held the TKIP
group key while associated, was cleared on disconnect, and GTK rekeys
every 8 seconds caused no loss.

Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_mac.c  |  7 +++++++
 drivers/net/wireless/mediatek/mt76/mt76x02_util.c | 10 ++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 619b9afd160b..73d2677f9af9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,6 +809,13 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
+	/*
+	 * ICVERR and MICERR form a two bit cipher error code, where both bits
+	 * set means that no valid key was found, not a MIC failure.
+	 */
+	if ((rxinfo & (MT_RXINFO_ICVERR | MT_RXINFO_MICERR)) == MT_RXINFO_MICERR)
+		status->flag |= RX_FLAG_MMIC_ERROR;
+
 	/*
 	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
 	 * interfaces. Keep them away from the station and its block ack
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
index e5d9d1bc9415..0ae32a151ee9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -459,6 +459,16 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 			wcid->sw_iv = false;
 		}
 
+		/*
+		 * A station only receives with its group keys, so unlike the
+		 * other keys, they can be removed without frames going out
+		 * unencrypted. Do that: a stale key left in its slot keeps
+		 * decrypting the frames of the next network that use the
+		 * same key index, which then come in with cipher errors.
+		 */
+		if (!msta && vif->type == NL80211_IFTYPE_STATION)
+			mt76x02_mac_shared_key_setup(dev, mvif->idx, idx, NULL);
+
 		return 0;
 	}
 
-- 
2.56.1


