Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6EA606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 11:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c5XrVdUR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzBE5mby
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bI6rg612QFK9lj3g7dABvEKKuE0sf1rgBIZTMlOgQkc=; b=c5XrVdURrocwHI
	qbAyvWTSuK5W+07IT4xTDHwW8on1U2L7nLLm5n8xUI65kXprov3+ZVtzhm+judY3rJJghoOLW+jaj
	BMlFnQQcodiF5L9OR3K02K8olY2mTncQKH3D+STHaQH/GOWPvUUSrgpIO3R59ouXtgEeRQvAUT+WN
	1J74tzcouay4J92QCeLZoESz0W0Ym3XUJ3wQzzkM1fFWVaCGhcr7dziY0iKnfDyqOJdEguza+sV2J
	Qhd2WvfK1Pld9Dy7ZFzAEhrutCoLYDMk/T6u223wRNx0NF1inyqGr5026bM52gYf2Sxhd2G/ZcDwe
	K6ko0RIt+o9wgwsq9iTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Tw-0000000GXK7-0y1L;
	Thu, 17 Dec 2026 11:17:08 +0000
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Tu-0000000GXJj-25Ce
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 11:17:07 +0000
Received: by mail-oi1-x229.google.com with SMTP id 5614622812f47-4b28d7c729fso418152b6e.0
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 03:17:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506225; cv=none;
        d=google.com; s=arc-20260327;
        b=Af9SA5JT6PWzFhwmauYrwCi0tFb3mkPKaG9qki452zu+YS7GxqGCt7C0xdKrGWmVUm
         +yBPKH+KcTtltMO01NMSdVDLa9Aj+oSVWZr15oVaSkOohg3sOw03gvVGnpO5uh2b6DyO
         8igsw8P3GKgmi16V30Yusc/qyGJ0XgZwNnuBiJ5Hpncli+M9aeP9FW416MLu+z0bUEtb
         U0+m4a+1jamw1gyOrIVPTIQ5M2OSIDZDqBbyTOlkc5MAYzzMhrb9DsabGQaiVYmW1jBF
         TzDLaB9JrcpMFuL1KClZIjjRTHmwwE/gnvTOiyg67tBwjoPYkOJeWD2/5UdnGkZf9lX9
         Ljzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bI6rg612QFK9lj3g7dABvEKKuE0sf1rgBIZTMlOgQkc=;
        fh=XLbrbkA7fYjkmcWHXKn9XSwbLP24wbNmL4uuLZ0Be0Y=;
        b=qomPXDBcS+rSJe3hgfXDaeQYzibikV4BuuGP4Ef5Mm7+aFum5nZjgmU2I1fAywjjxI
         +E6fRKePAQ5TsW1vm5o8pYhCda473mdfKDSdZWXDdm0bUpvGoCS5+gkZ2rdSAn2hFaj2
         STicSi5KoeTe9cLwukBfEY7a5vJ0dRAh0Q0jp26vVs8V87a8tV0+FrO8LSC6OaF1519v
         cCSluT2mg9FhI3woKH5rndtr2xMdmZUmNEpb28lzuhtUbClCT+kgmvp8Azbmo7i2P4wa
         /jLWdCDUt7AWM/CO1vAR0OvuI06JriG56GfMwv8zP2LbWgkZpy9rmYaKY0g+in38GaeA
         LCTA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506225; x=1798111025; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bI6rg612QFK9lj3g7dABvEKKuE0sf1rgBIZTMlOgQkc=;
        b=FzBE5mbyidpd3KoMNGguLacAZwV9W9gAAtLUH7DwCGwLMX4ZnXnJ9qxCxXnAJAVpqe
         mfscM5hs5bRDc+/uS4ehzAC7n+4gNjCEve9pU5ZqM/D3p9qipallDzoHNVOTa7H6Iou4
         xtp8mQv/qDfdtkhmImdhPC46PIyt1hxn6DFMr2tYrtnHWUGAhW2LNNzUSb68QNP4Wrtj
         VA98avIhqHJHTsjbQxZkOmO7BmfaJOFKgJ9Ey8lrI4loXAKxsYVkXTuw/irHYosluCyX
         IduLQCF99qjMg9HCllKNh8Wd6mKy9cpXKmfVYw8B4vHcxh1WlqCcfm0xBWpIZwYUU+mi
         /pvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506225; x=1798111025;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bI6rg612QFK9lj3g7dABvEKKuE0sf1rgBIZTMlOgQkc=;
        b=EpOWiQDqJaegVelVOCfX1NPisENIwgOUVdaPdFmATnCdlIraVdrkdOOnmucjWtE/N6
         JBLdC7djsQSj9WX3GCRg3cnSntUj2SoGcXedt69/65uDsmcugEBsZLl+RcKTWM0TOqpD
         JrkGJV+VR7vqYxc7Vl5Np1Td8MxHTwWqd21qkF1gJHKQ5DQ334Qrd55pB4IvfE5p7WGN
         dZGN6/uxYqBO7fWddGMrZ473f5Wh2XgNYE2WeOyixGIcb/2PJ1sgEVzC5AvRNdrk8EXb
         rDwVzDrgE9yirTb0oTLS3EUoRxcnl2nf0MjvPHD8OAO9n1wErmk5fHlKVSkj647CUnow
         femw==
X-Forwarded-Encrypted: i=1; AL+hErENUGr/047RGVngAWLesEwIB3w2R5sob9nfhGcHuqv0HV84/O4fO97y9Udezu4LPWOKKOOwHs/6WHm5ShfaRw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHxp/ZCfow4zaEvUsbc7IZW9JO8tSRNtWeinafOpcTH3zpioNVj
	Q2Q0t+yzS+F6O6YWFcECEg/iKpPFHYoSeWyObdC1aSr//moB7zV1wdBvkaa9o5RimzDEsXZkDxu
	8Y7+BNs50MajqjGl1UhDw6PQfmq3gN7Y=
X-Gm-Gg: AZFdTZeJ0CDiy8dWYR4WbFjy5hHODg0GP6oggA1eYsKZprNJTo4D8HK8UCQE3RTerCq
	DTFljJxCU3xrZHklFZQyV88XQUgCzHJz4tiBOubeD/bH5dTjWlJg1NwjibI2cQaZ24X3z2El2qx
	ru2kW2lrhaUYCmU0RDbbICwiqs7BreJGsm9mQkp/5LHoLU7V0fHBHXHAEbnnvwNNGW5KJdCyHnP
	4DV75os2/i8IVLJoaRe5SChBom2PS0FX/C0zKf/e7UzHax6CEd7fiAyDKSxkdUe8YAulaDXhkHz
	vnWRiGs29FiNo2F4rmtob9rTTKgvJ8VOxcTkiivPM3umcOvOJxP2sIizD6xERPa7kMbz+hFnLwA
	WBcZoxGNIiyAvTYtxAmAt7CixJyxf1EAQyfCcoPnfnAA226pUfCJm3oooVQ==
X-Received: by 2002:a05:6808:4498:b0:4b9:e65b:8c33 with SMTP id
 5614622812f47-582732c13b7mr928973b6e.33.1797506224863; Thu, 17 Dec 2026
 03:17:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217082919.738837-1-yyh94306@gmail.com>
In-Reply-To: <20261217082919.738837-1-yyh94306@gmail.com>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Thu, 17 Dec 2026 19:16:59 +0800
X-Gm-Features: Aa3M54okDRdSkXA308n9d-IL5H7nMcZVxwLp4SC3Obx8f-zdASr96xHPREH4wmo
Message-ID: <CAHGaMk884gq8fJnHxZJxTk_h+A=cHuTQ=5AoMp5ZtSukhqJA+g@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2] wifi: mt76: npu: mix NPU flow hash for
 RPS and gate on NPU RX queues
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031706_553948_AC1DF0F1 
X-CRM114-Status: GOOD (  19.68  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 4:29=E2=80=AFPM Yanghan Ye <yyh94306@gmail.com> wro=
te:
>
> mt76_npu_check_ppe() passed the raw 16-bit NPU FOE entry index directly
> to skb_set_hash() with PKT_HASH_TYPE_L4. Because RPS computes
> reciprocal_scale(skb->hash, map->len) using the upper bits of a 32-bit
> hash, any 16-bit value below 0x10000 always maps to the first CPU in
> ordinary RPS maps. In addition, when the NPU reports the invalid
> sentinel 0xffff, passing it to skb_set_hash() and
> airoha_ppe_dev_check_skb() treats the sentinel as a valid hash and FOE
> entry. Finally, mt7996_mac_fill_rx() called mt76_npu_check_ppe()
> unconditionally for all 802.3 frames even on ordinary non-NPU DMA RX
> queues whose descriptor info word is not an NPU FOE descriptor, which
> can stamp a bogus L4 hash onto unrelated traffic and suppress software
> flow hashing.
>
> Pass the RX queue to mt76_npu_check_ppe() and return early for non-NPU
> RX queues (matching the WED PPE helpers), return early on the 0xffff
> invalid FOE-ID sentinel, mix valid 16-bit FOE IDs with jhash_1word()
> before calling skb_set_hash() so RPS distributes flows across CPUs, and
> keep passing the unmixed hardware FOE ID to airoha_ppe_dev_check_skb().
>
> Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
> ---
>  drivers/net/wireless/mediatek/mt76/mt76.h       |  5 +++--
>  drivers/net/wireless/mediatek/mt76/mt7996/mac.c |  2 +-
>  drivers/net/wireless/mediatek/mt76/npu.c        | 12 ++++++++----
>  3 files changed, 12 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wire=
less/mediatek/mt76/mt76.h
> index 8f804a40..af2cff42 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76.h
> +++ b/drivers/net/wireless/mediatek/mt76/mt76.h
> @@ -1805,8 +1805,8 @@ int mt76_testmode_set_state(struct mt76_phy *phy, e=
num mt76_testmode_state state
>  int mt76_testmode_alloc_skb(struct mt76_phy *phy, u32 len);
>
>  #ifdef CONFIG_MT76_NPU
> -void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
> -                       u32 info);
> +void mt76_npu_check_ppe(struct mt76_dev *dev, struct mt76_queue *q,
> +                       struct sk_buff *skb, u32 info);
>  int mt76_npu_dma_add_buf(struct mt76_phy *phy, struct mt76_queue *q,
>                          struct sk_buff *skb, struct mt76_queue_buf *buf,
>                          void *txwi_ptr);
> @@ -1826,6 +1826,7 @@ int mt76_npu_send_txrx_addr(struct mt76_dev *dev, i=
nt ifindex,
>                             u32 o_status_addr, u32 o_count_addr);
>  #else
>  static inline void mt76_npu_check_ppe(struct mt76_dev *dev,
> +                                     struct mt76_queue *q,
>                                       struct sk_buff *skb, u32 info)
>  {
>  }
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7996/mac.c
> index 73e76e07..ae16b5ab 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> @@ -717,7 +717,7 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_=
rxq_id q,
>                 status->flag |=3D RX_FLAG_8023;
>                 mt7996_wed_check_ppe(dev, &dev->mt76.q_rx[q], msta, skb,
>                                      *info);
> -               mt76_npu_check_ppe(&dev->mt76, skb, *info);
> +               mt76_npu_check_ppe(&dev->mt76, &dev->mt76.q_rx[q], skb, *=
info);
>         }
>
>         if (rxv && !(status->flag & RX_FLAG_8023)) {
> diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wirel=
ess/mediatek/mt76/npu.c
> index c5169352..ceb2cf5c 100644
> --- a/drivers/net/wireless/mediatek/mt76/npu.c
> +++ b/drivers/net/wireless/mediatek/mt76/npu.c
> @@ -3,6 +3,7 @@
>   * Copyright (c) 2025 AIROHA Inc
>   * Author: Lorenzo Bianconi <lorenzo@kernel.org>
>   */
> +#include <linux/jhash.h>
>  #include <linux/kernel.h>
>  #include <net/flow_offload.h>
>  #include <net/pkt_cls.h>
> @@ -133,13 +134,13 @@ static int mt76_npu_rx_process_entry(struct napi_st=
ruct *napi)
>         return 0;
>  }
>
> -void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
> -                       u32 info)
> +void mt76_npu_check_ppe(struct mt76_dev *dev, struct mt76_queue *q,
> +                       struct sk_buff *skb, u32 info)
>  {
>         struct airoha_ppe_dev *ppe_dev;
>         u16 reason, hash;
>
> -       if (!mt76_npu_device_active(dev))
> +       if (!mt76_queue_is_npu_rx(q) || !mt76_npu_device_active(dev))

The whole check is correct but I think checking mt76_npu_device_active
first is better.

Zhi-Jun

>                 return;
>
>         rcu_read_lock();
> @@ -149,7 +150,10 @@ void mt76_npu_check_ppe(struct mt76_dev *dev, struct=
 sk_buff *skb,
>                 goto out;
>
>         hash =3D FIELD_GET(NPU_RX_DMA_FOE_ID_MASK, info);
> -       skb_set_hash(skb, hash, PKT_HASH_TYPE_L4);
> +       if (hash =3D=3D FIELD_MAX(NPU_RX_DMA_FOE_ID_MASK))
> +               goto out;
> +
> +       skb_set_hash(skb, jhash_1word(hash, 0), PKT_HASH_TYPE_L4);
>
>         reason =3D FIELD_GET(NPU_RX_DMA_CRSN_MASK, info);
>         if (reason =3D=3D PPE_CPU_REASON_HIT_UNBIND_RATE_REACHED) {
> --
> 2.43.0
>

