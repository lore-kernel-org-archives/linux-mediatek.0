Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA7F606A684
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 13:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EBwpGN8o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IFtHVWE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RxgmPERBeC2qXc/8OWwXN/gAQ7VUzA6la2JHmhIwZpo=; b=EBwpGN8ocqB9Cy
	MRYMmxuBgNaubHSec/alBoe/e+jOqWhkrn91tH6gz9U5/zG0q2Nh0gj/zUO95o9OdQyRUgElYr+iM
	oiHwsXh6S7bovvNaEf+ZqfOV9aHbST6DJwxNbap0Sfj8C6P66gtJorU5TW3v8oY5P8mNsdpHDtCb2
	q1i/lGMwDaH+8cKfpNqRAZJOBUwPLAzLxecB1L/fKfZH4MduMrau3vbejatYFtTJPljCP264T5CVO
	2/XX9xWdBDH/8aqqbbjfRDNebKwSSzs1kJD8d7rR4dgiAzUPfa6NIKVCHAzQwg2BeRWI7Il2liNIc
	+NAIEq6zHsvBoEu7yGgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTfn-00000000TVX-0UMf;
	Fri, 04 Dec 2026 13:50:04 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTfb-00000000TRI-2Mb8
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 13:49:59 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1115758b3a.1
        for <linux-mediatek@lists.infradead.org>; Fri, 04 Dec 2026 05:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392184; x=1796996984; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RxgmPERBeC2qXc/8OWwXN/gAQ7VUzA6la2JHmhIwZpo=;
        b=0IFtHVWExQJm/gDYuYA/YRQZxuxh57NJk5cJ5bYGjtGy668CLLNWBmPu0Fr/bWT928
         2wBuume9wfDngZ662zOTTgRnsUDRvCteT7xJ1Z3/JBCDOoC18T21OHWUg8JT2Ug0UY+F
         CamJtWVHX9/1W6h3rtdfR4NfYXs/7GgTUQVKQ9/c2lVGfD8OnV8L9rRUfcwgMbRBpnEl
         /iV2l47CAVir0qOnhw2TfX5SZYvmKAZ0yxcVBYRBxLHO+i6HqNJYMessp3unx2af0T2j
         +smh9vX0/YTUNPEDNJ0ZZpbJGQPAy7dBkS9ZFNFGIPdwRwhqWHGiaaCLrni0FjDcN+XT
         /qBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392184; x=1796996984;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxgmPERBeC2qXc/8OWwXN/gAQ7VUzA6la2JHmhIwZpo=;
        b=P/LuO2zbfBJM3YFeQ7QpAcN97Z3bfOKxsD9sibayKv6kg13u2gKoK7A6oXI8JNed75
         sufe/d3kGXY6lZ8ZzTcZ/BodVw4e+xnrOKW1A4rUtILPFp4XagVYlefg81ghEJDhICjM
         p3qC28lcpzwJpLQ7BFB1nKWf4dFoUsxqPmOfCHazsa2D2BQ722Y6fVMTrC+3ZjNvtfl/
         w41Qz5Tz/dgte6DyblF4k/cIisikqrFX7bBGV7nAT8qTKEcXNm/gWSKhZkyg3XLPH7vZ
         JrozyO3e05AvxEzP+ahSamo5WK5XA/wU8//ZqXF88j6MJLZb/itzgzSP831ncnI4fn9q
         3DXQ==
X-Forwarded-Encrypted: i=1; AL+hErFDf3iA6Kkx9sp8SNlddRt1pwDvRD8COmGMXfGx45+dU+HeonrpABEyRPR1kM/oPKVMR0VP46scREEPTNnYBA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHbUIyKCJQ7MTlJxAFhY1iOBOdOaHDDHSLXrOAuW3eujEXLw3HK
	Nf97pcqnujDJ8koIlD+T3angBc2cfcUjh+3irKkk3VLJEE4zCgrPoSC9
X-Gm-Gg: AZFdTZfQugLkPVLqFeCZILx1BOJJ/tSBZ19AHA6JLFCbt26JaziQZeW+4Dp0d9HvxSh
	TcH/ayLKmZX50luPQIuY1o5yHPNKRnyQ9/n6i7N0I/P8JuqWeu4M3OSM8AYuShuqevGQLjT6+aV
	CNG7mqJJW8RWLuP31LIcGI8MpmHjcybbpYnY9fHKk0kszL9ndJpzeP379VmQce1RjlygmbxcHVi
	+ZecgNiAoemozFelNMdVUPCYI3oJVx3DqQGakgMpaQPOCosSCZ8LMldtjz6bUXj+UJXipuSHeYs
	h7sJcK/zSZluvJ6grOSTQo8EWbZFkUfVISOqApGgVMJM1eVU5LH/H8xfyUnk1NznNDfdMpijvr7
	V1Wxf+TUQgw634Wk68UeMKdzF/qCUumDY0nDvuhfOswXMZdt9dspInUAcy0LjzkexCzfjKIxaJk
	oDv+Wnezed5oKiyDrwXHYKfb08pFcfwIwmZXeVHCrlXdnDyG+PQWMA51+RO9Ir0vKxco6mJgEma
	K8cxugBLzVxBTJjGtCPqAr/bRRK+xKVJunK9hEDyBXiDupNiuMOYkW3V9BPveyzYF5L4BAQFmyn
	rU/tKbuJec0fAKGfpVC9IRVBkx714qdkWhscNkbs9yCUyGsLNSZtg+20oKt7a6Tj
X-Received: by 2002:a17:90b:17c3:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b5e061968dmr1119007a91.8.1796392183858;
        Fri, 04 Dec 2026 05:49:43 -0800 (PST)
Received: from [192.168.1.102] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm3969691a91.6.2026.12.04.05.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:49:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware
 handle TX block ack
From: Zhi-Jun You <hujy652@gmail.com>
To: Devin Wittmayer <lucid_duck@justthetip.ca>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Deren Wu <deren.wu@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 JB Tsai <jb.tsai@mediatek.com>, linux-mediatek@lists.infradead.org, 
 linux-wireless@vger.kernel.org
In-Reply-To: <20261204020518.10166-2-lucid_duck@justthetip.ca>
References: <20261204020518.10166-1-lucid_duck@justthetip.ca>
 <20261204020518.10166-2-lucid_duck@justthetip.ca>
Date: Fri, 04 Dec 2026 21:49:41 +0800
Message-Id: <179639218196.50044.14470548991559937611.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796392190; l=3873;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=+d+2ur3UJzAB1pzHqhCl40RGpg+DUfOX6i8G6g9Zuw4=;
 b=6TzZyO/bALg+j/d6NV8hZAkINyxEv7Hh5QP3rbsQcp1kfDJmSStwSyT1HDQK7fK6n34kfYU8A
 xT4mkeXfmHKBDRc67DBHBZU9ymFrjgoz0bGARNvVU2bbULveERPqLS1
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054955_677100_EB5CD78A 
X-CRM114-Status: GOOD (  18.69  )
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

> Firmware 20261126 sets up block ack sessions itself. The driver still
> has mac80211 start its own TX session, which replaces the firmware's
> at the AP. The AP's reply never reaches mac80211, so mac80211 gives up
> after a second and tears the session down. It tries again every 15
> seconds, and throughput drops each time.
> 
> Stop starting TX sessions once the firmware sends its first block ack
> report. The 15 second dips are gone on a Netgear A9000.
> 
> Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
>

Hi a few comments below,

> diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
> index df48d84c0923..1c75d25da64e 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
> +++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
> @@ -1104,6 +1104,7 @@ enum {
>  	MCU_UNI_EVENT_ROC = 0x27,
>  	MCU_UNI_EVENT_MBMC = 0x28,
>  	MCU_UNI_EVENT_BSS_IS_ABSENCE = 0x29,
> +	MCU_UNI_EVENT_BA_OFFLOAD = 0x2c,

How did you figure this out?

>  	MCU_UNI_EVENT_TX_DONE = 0x2d,
>  	MCU_UNI_EVENT_THERMAL = 0x35,
>  	MCU_UNI_EVENT_RSSI_MONITOR = 0x41,
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
> index 2f3f1dcf0093..b08272698260 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
> @@ -1006,7 +1006,8 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
>  }
>  EXPORT_SYMBOL_GPL(mt7925_mac_write_txwi);
>  
> -static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
> +static void mt7925_tx_check_aggr(struct mt792x_dev *dev,
> +				 struct ieee80211_sta *sta, struct sk_buff *skb,
>  				 struct mt76_wcid *wcid)
>  {
>  	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
> @@ -1015,7 +1016,7 @@ static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
>  	bool is_8023;
>  	u16 fc, tid;
>  
> -	if (!sta)
> +	if (!sta || dev->fw_ba_offload)
>  		return;
>  
>  	link_sta = rcu_dereference(sta->link[wcid->link_id]);
> @@ -1425,7 +1426,7 @@ void mt7925_txwi_free(struct mt792x_dev *dev, struct mt76_txwi_cache *t,
>  	txwi = (__le32 *)mt76_get_txwi_ptr(mdev, t);
>  	if (sta) {
>  		if (likely(t->skb->protocol != cpu_to_be16(ETH_P_PAE)))
> -			mt7925_tx_check_aggr(sta, t->skb, wcid);
> +			mt7925_tx_check_aggr(dev, sta, t->skb, wcid);
>  
>  		wcid_idx = wcid->idx;
>  	} else {
> @@ -1881,7 +1882,8 @@ void mt7925_usb_sdio_tx_complete_skb(struct mt76_dev *mdev,
>  	sta = wcid_to_sta(wcid);
>  
>  	if (sta && likely(e->skb->protocol != cpu_to_be16(ETH_P_PAE)))
> -		mt7925_tx_check_aggr(sta, e->skb, wcid);
> +		mt7925_tx_check_aggr(container_of(mdev, struct mt792x_dev, mt76),
> +				     sta, e->skb, wcid);
>  	rcu_read_unlock();
>  
>  	skb_pull(e->skb, headroom);
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> index 74922f41da74..cf309e524947 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> @@ -751,6 +751,13 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
>  	case MCU_UNI_EVENT_TX_DONE:
>  		mt7925_mcu_tx_done_event(dev, skb);
>  		break;
> +	case MCU_UNI_EVENT_BA_OFFLOAD:
> +		/* The firmware negotiates block ack itself and keeps the
> +		 * peer's block ack frames, so a TX session started by mac80211
> +		 * would replace the firmware's at the peer and then time out.
> +		 */
> +		dev->fw_ba_offload = true;

Doesn't look right to set this with every event.
Wouldn't this always be true with latest fw? Maybe set this somewhere
during init?

Best regards,
Zhi-Jun

-- 
Zhi-Jun You <hujy652@gmail.com>

