Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50380606A327
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 12:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XwkZ/Hgw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocr2Rc2X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aw/qs16rBnJfvfZRynQaBCUcmAVoks85q48uZv7YzfI=; b=XwkZ/HgwH0hmrD
	cI5MRaiPl7qeTs2+hLSx534XuAn7T1xgqCBb473JGru80n2ThFyAfra/c0c7QLv3gfogd+j8MqyZT
	lgtfU5PxQYnzxvw7xXucM119aL1I+tLKLsqrsLGGD+wkERn07iuIRQ2kpf8cDmTIm74fm/MEwQu9Q
	KutW5RBcvVfjoBsnGHuRdS6uSLoCtUeSHK6UqxXljVQAUNucFHfbsXVX3mnRDylbDbGcWqY0HFXeZ
	p+uItwXbDQY1CEn6sBM15pIQTTO8q158MKHd29A0UIBdRN0DvC4ENNaQa1s9/+WEvQcoXNMR7vb9b
	yOwk1ovtZIUwbiWTULxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd58P-00000007TJn-00N0;
	Mon, 14 Dec 2026 12:26:29 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd58M-00000007TI4-0psk
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 12:26:27 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1477273a91.3
        for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 04:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251185; x=1797855985; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aw/qs16rBnJfvfZRynQaBCUcmAVoks85q48uZv7YzfI=;
        b=ocr2Rc2XZlQHhzohRGg20HA4Y6t0zMe6z8aQVz3OSSDGb9w+raR0hXP5T9getNGmbH
         NhbWkKNrv3TJ0w51Uw5RhQ2Y6mKWXebRwf760hQATqTISEOsdmYxklbkd0BevCgtoZ4t
         MsLN+yUiPGFFsnghAIxlih6T+hs8uVpJwqO2CEeSiDYwmRaVMQfHdSt0frJLG+DiDEPE
         lyOYvzsKegnHxLs1tCtikvW2p0yr4S97PIsA9beEPuCCtnJKMQy3wvX9bH1AVpSjFoq2
         DX2I0mITtpefdF7AnoqV3H9W2wk/620hOWOozoEtCKr4x56HDaJX+20BcozKjQP3BiJr
         LXmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251185; x=1797855985;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aw/qs16rBnJfvfZRynQaBCUcmAVoks85q48uZv7YzfI=;
        b=vXpsVkS/VvBqEEU6lu/9EzgafM/4OIe8sA/PSgfKhhytbO/AxpYHW0OQJ2XTIad42/
         SdWIr3jp/RpuO5Kk1zILmt/a4BO2TPPDnpjq1WUfb2Zles9imsa+oxhLaDUWj06pjyNc
         gpp+J3zEqfzm4kd1OuTCA7lsJ+BUHvDvVbP6/Ps5XAFHaZNv7kRoWtA7xHwQJTi6Ipun
         PCPm+JJPUXSwJRkxfOC1Fc5MqyK6SzRkX2aOy6PD4usfLWp8s1FksqvMwuToxYMhQG6A
         r5P1Mh/hwKsc2GMCrA+9JZDEV5f4Qk4j4vlzXC4RU2wse3P0w+0sPINjcedjpX8JCJ5t
         I20g==
X-Forwarded-Encrypted: i=1; AL+hErGurmBQiT7id8vdagQd1+U8zyluHyJmkfE9FybAI3WRWZKRkLusBHDrdJfioauePJum6pZpvLXrDYTB1URs7w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEwkrCK1a3G8vh0+TRooBHshAYPbhs66IbXKma8K7UcbwUI7VCJ
	fm4oMNfSuaHjN4lb4OZWIB4zBEioc1qyvlkyOpXGQkS4pdnpMhnLYCWG
X-Gm-Gg: AZFdTZdUecoGI7PAXGBGnn3be0Gw8kjWBv5Lev+T4zE2b7xBuauGSBk2WUB3OYv8qcb
	FF8+oPiY/NXJV1RCDhvtrSEYgue/6ZN+dSVH8bOGVcWeAevxiQAo74HCXKMlRqVwEb3JH/Yr1Xb
	BJdEUZ4fR+/O9r57xN6i9WLVaS+bv6GCydi3D6n+JexmLldzCggmxLEoXN3WD2fAR9sQFwzI+mH
	Z0jVtql0qrk3NPPO8dUj/ptMBF+t2thimA435QFq4RIrezS7Qsfl7IrLCGjPTBcXAECODgrXlWf
	Kz4CDuNcELM/Q6eieF5drU7rIjFpqRLUaTHeAem3N+uE1WnAJIWWQEYkYw3T52WJiNO9AbUAG+T
	MrQelEahca/eSqLipGSRaAbw/MjpwTBG44UAfJCvNtltyBioWMB/Kco8nwb+oWJVvwwxUsZh9vG
	S4gl/lTlgEZQNOeMOqqPoZbTptMyA0Ms4Qux4M7X3nyd6U0X9yClOc2ZdGJbrvyzMhTZiPd3OoX
	zOtqPnzIpeywHOKexZS4iZBhhQgQRqCIAlAdpBLCngQtQlAFRzoi6HRdVW52WYFTESqfuGhBbDp
	s+h/PD6xMCKrThonreswaGCB7uDVwjLlk5RkOUhH/bts3cn5OepwBmAdMURJ2iACpQ==
X-Received: by 2002:a17:90b:39ad:b0:3b3:b0f4:1bf7 with SMTP id 98e67ed59e1d1-3b8e9fc08c7mr4426613a91.23.1797251184975;
        Mon, 14 Dec 2026 04:26:24 -0800 (PST)
Received: from [192.168.67.146] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm17534732a91.0.2026.12.14.04.26.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:26:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH wireless-next] wifi: mt76: npu: mix NPU flow hash for
 RPS and gate on NPU RX queues
From: Zhi-Jun You <hujy652@gmail.com>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261211015036.2960222-1-yyh94306@gmail.com>
References: <20261211015036.2960222-1-yyh94306@gmail.com>
Date: Mon, 14 Dec 2026 20:26:20 +0800
Message-Id: <179725118007.1868.2352158413102084736.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797251186; l=1980;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=0CnX2+ddFdawpezKjEF9w77LWX5wd8LgHwN6LGoPhUI=;
 b=MU6WHm2y+ZXDtrbHgkjjK0Vfy3ZRkyUYOsmpslaO+7J6hUCOR0kULyYXiullcOOJX1ZXXGA48
 Ln/zLzsKC2vCyb9nnvw0lchFeJcVyHUjsOdrPQrDgWV0zypmeGzUQBH
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_042626_265486_991DE72E 
X-CRM114-Status: GOOD (  11.22  )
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

> mt76_npu_check_ppe() passed the raw 16-bit NPU FOE entry index directly
> to skb_set_hash() with PKT_HASH_TYPE_L4. Because RPS computes
> reciprocal_scale(skb->hash, map->len) using the upper bits of a 32-bit
> hash, any 16-bit value below 0x10000 always maps to the first CPU in
> the configured RPS map. In addition, when the NPU reports the invalid
> sentinel 0xffff, passing it to skb_set_hash() and
> airoha_ppe_dev_check_skb() treats the sentinel as a valid hash and FOE
> entry. Finally, mt7996_mac_fill_rx() called mt76_npu_check_ppe()
> unconditionally for all 802.3 frames even on ordinary non-NPU DMA RX
> queues whose descriptor info word is not an NPU FOE descriptor, which
> would stamp a constant mixed L4 hash onto unrelated traffic and suppress
> software flow hashing.
> 
> Only call mt76_npu_check_ppe() for NPU RX queues, return early on the
> 0xffff invalid FOE-ID sentinel, mix valid 16-bit FOE IDs with
> jhash_1word() before calling skb_set_hash() so RPS distributes flows
> across CPUs, and keep passing the unmixed hardware FOE ID to
> airoha_ppe_dev_check_skb().
> 
> Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> index 08f3d7249772..1120d0dadca1 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> @@ -710,7 +710,8 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
>  		status->flag |= RX_FLAG_8023;
>  		mt7996_wed_check_ppe(dev, &dev->mt76.q_rx[q], msta, skb,
>  				     *info);
> -		mt76_npu_check_ppe(&dev->mt76, skb, *info);
> +		if (mt76_queue_is_npu_rx(&dev->mt76.q_rx[q]))

Can you put this inside mt76_npu_check_ppe?
Both wed_check_ppe have the rx queue check inside the function.

Zhi-Jun

-- 
Zhi-Jun You <hujy652@gmail.com>

