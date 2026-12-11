Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AD2606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W5lj6ItQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDB+Ovzw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=76Dh1oXw/o8W2i4VzTa/LUpfR9knP/AJcpVaRcTQM8A=; b=W5lj6ItQLpN61E
	Gm5QFGcft1fW6ymdxhtyaaG7mKCIVaAPe5grgO3s5F6PiT1JCtyfOWitH7KqLwdHZRx5tQENC+5MG
	HUGNfpJJxlnDPv1i0fhsX1JwWucCkZT3Mv0mOeyx1nVDBXtAE5fp9Kkb4aGyX5gKC3cIYhK1C8Y7k
	4/5Qafxhq6SxM0FEs828wyHNCS7PsvQoFRY2cvw8Yzee68CK1u9xJLXE5Ft91wvig0+7sJPHZ85eB
	TTsULqe/WfDCDsqP44256IYhPe9GmtGybi0n8JIjr8xDL6JoAghLWGMkft1QCzJlcOyed8C2O+SDg
	UeW2ZgBpaH53W3sFcUXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmk-0000000H3HQ-0GjV;
	Fri, 11 Dec 2026 01:50:58 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmi-0000000H3Fr-013t
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:57 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso331757c88.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953855; x=1797558655; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76Dh1oXw/o8W2i4VzTa/LUpfR9knP/AJcpVaRcTQM8A=;
        b=yDB+OvzwWDRR7Xa+Vf64ce9DUYVVrbgRZbp/4P2K1WqDdXGmebWpk9gQ9rbNusSuqQ
         hgACIokZ0M71OZ0IVKmfgFWh7HN5tBoPDBHjp6nazuyVwY9PaqszTkKhFUDIbrzgnkhQ
         gTBi5rn+jPYqujjdfrhTli1YwIphB5SoeST3YqJiOAULkCVC43KD8TTdOzgBZo04f7rI
         3iumrLOho1YZH/3YfTBekynOSg3ZttWhhW3OC4LZBYd+RxXRKwgiXczS4rGDtQr48X06
         F+xBcVX151rc8zEc8766r9lIy2ytvrST6vlv51BoHu7WZCNENpwyi4ZxFKaGD97V21Yz
         eqWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953855; x=1797558655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=76Dh1oXw/o8W2i4VzTa/LUpfR9knP/AJcpVaRcTQM8A=;
        b=IFjv5y0W+/T+wNX5ARhWNuXphXvBNuzWpGAtoUCXYOossj8Jy9YDk9BBDNbwvxJVvY
         SChl/XSjf4kFbQhz1dovSSXnN7DDGIqb/c2bogUp4AtcGXl6uRX2U+vcm0USQ3vi2vZf
         dHAY3fuiF1UPvh6rKw6SjOx4ydY03If1NElL5gFg5GZ7hgKAsBFU8V0FVlfXpDud1Ovu
         HXqj1iMa01kHwNOwLXDbdvJj9108iMDZez0fFVwJLa8JbGEM96tiqrgdaIE8+qxaJI0H
         LJPJhModpz0bpVKaMCJtGIvWOyjexOZyt3Wx6TdN8POoqxpI21fQPfZujZEgIxgzU9O4
         o5tg==
X-Forwarded-Encrypted: i=1; AL+hErFg0nyKT/Kjgb2yZJNBGGoVptiIIpxCv4NKycraLrTfC1SQOft61TLZ+z5093AMWV7UOy/dPTsVKRQofKy7rA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEsEjrIqruaFjpG33BXGZcjxGyFb2YWnBMa8h/sdl5q7CfivPR+
	P6+eVgQdUro02k055EYLGDZw02fcA8ddpD/esKkTuyQdNvw6Lx2r2l60
X-Gm-Gg: AZFdTZdViXy4Z/N7BImYA+vs21+i3YPZE4rGh1398gIR5TEe0qBPS5S2Gz6sROBMCVe
	7EjeJch4rpN2/r/4c4dlLFzqAkmreYOi7b/JZQOLn+eytaiVybiO8xgYv+brMu/NNtuHys9enGP
	sg2Sn7NlSpOhXV7CbjDBXj1+S24m7Dt84Qp/J47yaWLRfc9MmBfmer3Ri6gfSaXRy5jOLZOrXgm
	Ks2clgT4V0uPshwZNMmrzOJhXzonNt+96+m8FVc7Y3PAXA7GFAg5R1S4HllXssKZ3Au58W4e2Lw
	4LkMKE8I8kDWdEAsorbXL7AJYopNok69qIVvCdk45sP/d2+D8QFlNFeIPyHZytbR2CvrYXK5VQf
	wTYoKNWZHv1ecPwr6F3dkj3IULrthoy0FoorwjtwrJkg/1d0ujCZtH8Hs8HTmcPhwEebo0AZc8o
	o/88BmdujFbN9/GPUpfZHriT+i1BZZZcg1Q7HPv6v3b/MjHb6JrpnyYJuE4UoopTe4YyX+RTZGr
	DdR0pp2E/xVBOlZNTpGf1X1kFsfJ8f++CRyLv2MA3tNPKvIn+ZGdaYwG553fF9G26oX+/1D5DOB
	tK6febmXiSp+dDraJihjH+1eB9MhmJBbPsOW
X-Received: by 2002:a05:7301:3c0b:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-389e361fa2emr1014617eec.20.1796953855272;
        Thu, 10 Dec 2026 17:50:55 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm429484eec.24.2026.12.10.17.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:55 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Jihong Min <hurryman2212@gmail.com>
Subject: [PATCH wireless-next 3/3] wifi: mt76: mt7996: clamp >80 MHz EHT BF ncol to nrow
Date: Thu, 10 Dec 2026 17:50:42 -0800
Message-ID: <20261211015042.2960411-4-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015042.2960411-1-yyh94306@gmail.com>
References: <20261211015042.2960411-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175056_049416_6C7CE028 
X-CRM114-Status: UNSURE (   8.10  )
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

In mt7996_mcu_sta_bfer_eht(), bf->ncol_gt_bw80 is populated directly
from the peer's EHT MCS/NSS map without bounding it by bf->nrow_gt_bw80.
When a peer advertises more RX streams than supported beamformee STS or
local sounding dimensions (for example on a 2x2 beamformer talking to a
4-stream peer, or asymmetric 160/320 MHz STS), ncol can exceed nrow and
request an invalid sounding matrix.

Clamp each >80 MHz bandwidth's ncol nibble to its corresponding nrow
before shifting into place.

Fixes: ba01944adee9 ("wifi: mt76: mt7996: add EHT beamforming support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...rs/net/wireless/mediatek/mt76/mt7996/mcu.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 387eb32c..fb584a5f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -2233,15 +2233,18 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 
 	switch (link_sta->bandwidth) {
 	case IEEE80211_STA_RX_BW_320:
-	case IEEE80211_STA_RX_BW_160:
+	case IEEE80211_STA_RX_BW_160: {
+		u8 nrow;
+
 		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_160MHZ_MASK, ve->phy_cap_info[2]);
 		sts = EHT_PHY(CAP1_BEAMFORMEE_SS_160MHZ_MASK, pe->phy_cap_info[1]);
 		nss_mcs = u8_get_bits(eht_nss->bw._160.rx_tx_mcs9_max_nss,
 				      IEEE80211_EHT_MCS_NSS_RX);
 		nss_mcs = nss_mcs ? nss_mcs - 1 : 0;
 
-		bf->nrow_gt_bw80 = min_t(u8, snd_dim, sts);
-		bf->ncol_gt_bw80 = nss_mcs;
+		nrow = min_t(u8, snd_dim, sts);
+		bf->nrow_gt_bw80 = nrow;
+		bf->ncol_gt_bw80 = min_t(u8, nss_mcs, nrow);
 		if (link_sta->bandwidth != IEEE80211_STA_RX_BW_320)
 			break;
 
@@ -2253,9 +2256,11 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 				      IEEE80211_EHT_MCS_NSS_RX);
 		nss_mcs = nss_mcs ? nss_mcs - 1 : 0;
 
-		bf->nrow_gt_bw80 |= min_t(u8, snd_dim, sts) << 4;
-		bf->ncol_gt_bw80 |= nss_mcs << 4;
+		nrow = min_t(u8, snd_dim, sts);
+		bf->nrow_gt_bw80 |= nrow << 4;
+		bf->ncol_gt_bw80 |= min_t(u8, nss_mcs, nrow) << 4;
 		break;
+	}
 	default:
 		break;
 	}
-- 
2.43.0


