Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB45F606A683
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 00:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kIGH25dD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRbrpqvu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/k5zorNro95YuL4pQS3e88o4TkzNdF/c2iIcy6nTJD4=; b=kIGH25dDnsnGK0eSOY4jzEF6tR
	TZzmhIdf2iF9qjhJyLIkxlB7yWlIwBuVHYo5iE8Cx8dAsS/3C3DFB2t+LmTAYgEXFxELqhABRoWHI
	MCyCvE1AQcl5z4gkr62Qj4yDu/zHulSPzBYieoNRWBb++bhEil3Ot1SN1nWVXxLR9pu3YtNSQckwC
	VJVwCwnKZDmLruWoTJmKZrDrHVZCWYeCI04qYU2TRigSr1UZli0+xS4mlg4gtwQrH2nX2GhcaRulx
	xobE7Nu9tuUKUy259aKHTYWRO3RpS0Y+kOWIfLr464lufkZBcVOduHnC6pnbbcwRPX2ojR5u+5OnT
	HTeEJEag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQO5-00000000k1j-1zoc;
	Fri, 01 Jan 2027 00:20:53 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNy-00000000jx8-0o9O
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 00:20:52 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so76157305e9.2
        for <linux-mediatek@lists.infradead.org>; Thu, 31 Dec 2026 16:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762844; x=1799367644; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/k5zorNro95YuL4pQS3e88o4TkzNdF/c2iIcy6nTJD4=;
        b=MRbrpqvuAeqCKrsbZcrmrWw9TALsd+UgtmZNTL5f90eeFEXBQl0Jz5K796Cq2vBSgn
         3B4BlB2m+UvRJ3I8P4+nWewqukcMzKXCfA73VsTmUpEJ3+rsoPdmr1PCkaBha2XvC0gM
         Ytg/+lya74hHhnbjCaXidps/JeYVgFdCsC0xh83Bi84ipZnCO9+oE+mqzearBdPH7CYa
         FahXqztckedz9HlxBY6ve8s0YqfiId6PlMQHVZF/wEYObFjkEK1Sz9B//4B+1hd3w0gz
         2vHjHyDXZ1Lawob90sgcDzpOIxLVBp/JZSQK0Lpr9kuOoIkR1XU1tV/nY9POd5saDcM+
         RpJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762844; x=1799367644;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/k5zorNro95YuL4pQS3e88o4TkzNdF/c2iIcy6nTJD4=;
        b=sqJ4ns2pkIrRH79EEtsOnvS1XbECeIgz9lH3d9eupMmS/meHKobkSZfWXxHJQVRvHR
         YX1AR4bG7qnMZeEq11lp+nATa4BgIDHC48QEM5sDWm2F80H6zzS+RJ2Ck4yzTliv+nd/
         O+bvefutHA+UdArjwMdSF9g0cuVvdCg1Snh+ke5cza7crPugyPJv2acUj1jjhtSE6smc
         75wJa3DG3jyoVr1aLTmKWEia62iLUaR+IR5RjDi7FZKU2Lhkvs6KRESE68KbET43SOZp
         2pX5neVir0WFIfZ4BJvOCRUSkuuF3ysWl1nfSBcJt77+eYTrTAVlM2z/GknFeH3KNOY6
         kW+w==
X-Forwarded-Encrypted: i=1; AL+hErFmviFG7zOCxMXqqTxOi7xHbwrFfQgNslum6/+vYXAFkztaxrmNHr8NTXGiGfazEOngk1AzVDhbe/HewUijUg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHItjmEjh38f551hgg6E7vyspdfS8es6+5LGHwOi3sB7HdnmRbs
	eU0bIuK5cP0O6sSM4bE4ppluTMbcF/wnnAxPN6uJg19owwPuXfv/x5KD
X-Gm-Gg: AZFdTZeCeP5/57ebk6zd49lymyTVOuk/MSaUdtHyyGVhMqGLi1nBZS5UWZZdndqpvt/
	ag06SAuJ493kHoi/N/b049hdI6jKuzH5MDqkVtX65RCD3Wrsh4acZBkPPVjrOEOBDZf93oCujT/
	AymX8thJDKjUUrE++Ap/9x7ffniA3grOdpRpquCsSlATQ71ADOk2mVXU14W4iCjhTU0nw3B0dbC
	LqGNWiho/1m6Dg2jYZOLU5f5H4jC4T5gjAAe7ZZLXR7+pJBosBo7KLVl5wxqTI4rwEy9fN7XKlb
	WyDNTySKvHcVYU/Rqz61jD29OwNzRIAS3t+vLHVrAeNscO5qID2up6RaEozUgsLQwdFjMRweP2j
	Az8SDmFs4fEAkTL5w6hcSPjr2Y8qSLyRGySgYDoRkTRIkILMlgoozlYiuHJdOWu53wZetc0YYQb
	MPZ9bQCZV//HklUV82MV38ZEvRphMSCv4rcz170rT11a6dSOHtaBYtfVJt50rNcgHI3yPdmWvAv
	aLwKmuHbg8QZqgRjmmodAYnkeu0ZYgHJjwuUoEfN/VJ5UesQr2aSq29c2rCyV4pPK5sEr2diDUD
	KXwnOiBGJWZ4CSuxAWcuc1p8y3aWr1jWMKN8321lgydL4hjuATSyGBVzRg==
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr469360525e9.31.1798762844166;
        Thu, 31 Dec 2026 16:20:44 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm887858945e9.1.2026.12.31.16.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:43 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:37 +0300
Subject: [PATCH] wifi: mt76: mt7925: Only walk the linear part of probe
 frames
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-mt7925-p2p-headlen-v1-1-ee96681a4bf9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3YSOlwUX8W4wPIXxmhtWjQmh
 He3wvJbnLNQQlQkOhcLRXw06ctnmENBdur9CNYhm6SU1khl+DkfO2k4SOAJ/fCA5651rq5sfTI
 lKIchwul3m16uu9P7doed/yda1x8V9w4EdgAAAA==
X-Change-ID: 20261231-mt7925-p2p-headlen-96ff43c4810e
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 James-LY Huang <james-ly.huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762842; l=2843;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=8opIOkyiCaDyeM9MtQns5rUIJqXmbzYNEXVNlqmvpWA=;
 b=qe+3flqVBdiMQoDEz+vcMIrLOnHj/uzaEDc3H1Yug2IyU6BsYpqWByg2nd5vyldd9GQDqFpBs
 vD9LHektfeuAwVcQqJOGLdE6ZMOoqnO5YvaDWDLG9MZ1ZAMak+yXRNX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_162046_315286_69AA379A 
X-CRM114-Status: GOOD (  12.91  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7925_rx_drop_p2p_probe_resp() looks for the P2P and channel elements
of a probe response through skb->data, with the element length taken
from skb->len. On MMIO, frames that don't fit in the first RX buffer are
continued in page fragments by mt76_add_fragment(), so skb->len can be
larger than the linear part, and the element walk then reads past it,
into skb_shared_info and beyond. A probe response larger than the first
RX buffer, received while scanning or during a remain-on-channel, is
enough.

Bound the walks by skb_headlen() instead. Elements in the fragments are
then not seen, which only means such a frame is not dropped here and is
handled by mac80211 as before this check existed.

Fixes: bf9493ce214b ("wifi: mt76: mt7925: drop probe frames received on a foreign channel")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
The read is out of bounds but only steers the drop decision, so nothing
leaks; KASAN may still flag it. New in this merge window, so no stable
tag. James, Cc'ing you as the author of the P2P series.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested on hardware.
---
 drivers/net/wireless/mediatek/mt76/mt7925/p2p.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c b/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
index 042a05de24..7dba97d0c3 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
@@ -167,11 +167,15 @@ mt7925_rx_drop_p2p_probe_resp(struct mt792x_dev *dev, struct sk_buff *skb,
 	    !test_bit(MT76_STATE_ROC, &dev->mphy.state))
 		return false;
 
-	if (skb->len <= hdr_len)
+	/*
+	 * Large frames are received into page fragments, so only the linear
+	 * part can be walked through skb->data.
+	 */
+	if (skb_headlen(skb) <= hdr_len)
 		return false;
 
 	ies = mgmt->u.probe_resp.variable;
-	ies_len = skb->len - hdr_len;
+	ies_len = skb_headlen(skb) - hdr_len;
 
 	if (!cfg80211_find_vendor_ie(WLAN_OUI_WFA, WLAN_OUI_TYPE_WFA_P2P,
 				     ies, ies_len))
@@ -253,7 +257,8 @@ mt7925_p2p_rx_drop_chan_mismatch(struct mt792x_dev *dev, struct sk_buff *skb)
 	struct mt76_rx_status *status = (struct mt76_rx_status *)skb->cb;
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 
-	if (skb->len < sizeof(struct ieee80211_hdr_3addr) || !status->freq)
+	if (skb_headlen(skb) < sizeof(struct ieee80211_hdr_3addr) ||
+	    !status->freq)
 		return false;
 
 	if (ieee80211_is_probe_resp(hdr->frame_control))

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-mt7925-p2p-headlen-96ff43c4810e

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>


