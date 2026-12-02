Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597A5606A33C
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 04:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ISnOakNU;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fRfaNsbu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=; b=ISnOakNU0n9EOz
	hHKK1rCTvW0SernRNxvN6eB4BWHfG20RZLXmJvydEVdq0W1L0MYJ9U/ZC3u+7wNpsvdpgSOhTThUC
	3AhPR8/9HjL9jcUuqH3M0aE+jZ9tWAfJPsWO2hih61mNv+Eud8AmJYVuonLxgwtPXVxZNnB1LSKJ/
	fGjv6rUl+3flvp3tOBV0nItsaQzSAQ5LAyRczitoW7mgbt6+r0gfq0fZffPFnh2IpSHZvwxQhbHkn
	u1jkftxA+Kb0KXVMEs7MS3l9kWF2XJp1GKXWBst7YzVUZSYu62IRtLDdewB4QvEYQMQcp5QcYlrM5
	XOAEvtmZgXAHDI6vTHmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYblD-0000000AB3U-0a1t;
	Wed, 02 Dec 2026 04:16:03 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYblA-0000000AB2n-1ggD
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 04:16:01 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso8767569a91.2
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 20:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796184959; x=1796789759; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
        b=fRfaNsbu23hkqQbM7RTiD0qqe1DxLzhaL4Kqt4bAyEWm3ucyA1km9F9XeK1zJfw09n
         0fDgNw6oHM8Asv8KUb3B6szyvtVIKLSG81jScOfEip/Ba3Aak9OTNLHoH+gjP72EFphq
         D4JT8Qxe49hxfZrV4JXe2/wt2bpy20qkRzFB0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184959; x=1796789759;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
        b=oNzp/4eaffULznK1YAhEEKqcnpZTQgsuSegwl+gBA4XIjuiYvuR473pUDR0XHyhfEa
         l8nQs5XbE2DrxIv1eVp0uGtTz/P8TzB8S0Q4B3l22ZDvADjXCeDfirp4vIfN+Qtz3oMM
         P9VMaeEakRRRp0vhC3He5hRmwOXKFFNnseYwUyxA/F803XpapMR1hgd9F43VyZS+L3yW
         ov2adhOw/M56gYWpK3V5uVKbkp1bXQD5Phm0nAn+K2oVYxMpPGT15347cgLkyAEDzJUq
         jw1zt+g5OKa0qSllv/c8rldgn+ssCIgxD1KFajr/LyZb2lzdF5NYTzsp6G1mW4fu+yvm
         shPw==
X-Forwarded-Encrypted: i=1; AL+hErHKhnAo/4TNz3Zp0OfFBb0mwnGvpDSqQX2A5XKtF/3CqwmCAtEBMVOQbWLZFZ6XoVQbbjeDgkT9620KIbG/GA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8lCaoYOOYXTseMNWKQKFxWe7F65VcaXWAPVN8eWD8WqUPT2PCc
	lk5cNtFq1AWEqtcmlWGmjwBifbvvIMfOzrg5rzlEqDAnMpcBHRSjXJIyIZx2sKnL+7qIsceE2en
	It20=
X-Gm-Gg: AZFdTZdvYlVF5YMF5fUdgqpqaxjizmNXbJFoptMzfOEWGl9p6mqIAkWpRO8TuJaaKLN
	u2iNrVpTrKDHRio8Dkn/1zhhpfEWO2g5g6gDGqQaYYo/2EG1B8AufVxhmRwFdHx9HU+mm8BuhBN
	lVK1jjP/QtxzwvXMH7YeeANNG1e1sgeGx3nayb1sRJkaoBp0HaPTTwMp2kO3eiz1geA3ASh/HMm
	IO7XnBdAVwZn11zk+Dw7mV1PXNOPD3PXySpp34a0y+8Z8IB03allY8y5zOq/KY4uiN2+q5IumIQ
	tUrXMUh5bpMF5qnM47BAEtp348JDNSu58uZJdef37FKoOYwtAgrTyiRPK2e/JWyNswffEdwkQZv
	POe1b6Kfy7FYmtoPV1CFCKBjH0bPi7GFvHvVmsidaegs6OL/nqHLu1gCbIilU/1A/VdHlIb6hY0
	oov9r0Lu5JEfrrBA+dBs+7hiLjKvqxIhUWnWp339JuZoJQ8ImMX8e5k5693HubN0nwbwQI7T7Fh
	ZZqT9ZYMFTq15iuId/0bG0ymg5JqsV2d1hbOoeoe+P2QiiO/v7CDxvzyjlLNHV7jmZjLHPVMOhb
	YNOtJl09qTajunXqoKwaIBC0FzTH+eiAJVFAvVHaz1IV195XGxe1fRLAnGj/VdH7xg==
X-Received: by 2002:a17:90b:278c:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b41c97ac78mr41724035a91.53.1796184958839;
        Tue, 01 Dec 2026 20:15:58 -0800 (PST)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com. [74.125.82.181])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c29sm20850024a12.1.2026.12.01.20.15.57
        for <linux-mediatek@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:15:57 -0800 (PST)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so358375eec.0
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 20:15:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEd0CBvGKm3vOJaAz3Saw5bCTjCZyXsY5doy6XoDIFgIELqjk94PTacAAz/hLaYSpqy5wyya/S+LEjSEwvvxw==@lists.infradead.org
X-Received: by 2002:a05:7301:923:b0:36a:1709:458 with SMTP id
 5a478bee46e88-3856f859121mr41729196eec.27.1796184956334; Tue, 01 Dec 2026
 20:15:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
In-Reply-To: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 2 Dec 2026 12:15:18 +0800
X-Gmail-Original-Message-ID: <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
X-Gm-Features: Aa3M54oB3SNvRWXVxMB1wJWw_QSZJdD9KZvUHLWHP-KyCJv0ZbljXelYq5XMSQs
Message-ID: <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
Subject: Re: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in
 write_pa helpers
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Paul-PL Chen <paul-pl.chen@mediatek.com>, Zi-Hao Huang <zi-hao.huang@mediatek.com>, 
	Olivia Wen <olivia.wen@mediatek.com>, Chen-yu Tsai <wenst@chromium.org>, 
	Project_Global_Chrome_Upstream_Group@mediatek.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_201600_474699_71C25920 
X-CRM114-Status: GOOD (  14.02  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 7:25=E2=80=AFPM Jason-JH Lin <jason-jh.lin@mediatek.=
com> wrote:
>
> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>
> cmdq_pkt_write_pa() and cmdq_pkt_write_mask_pa() build the WRITE_S
> target address as SPR << 16 | (arg & ~BIT(1)), but only load the SPR
> with CMDQ_ADDR_HIGH(pa_base) and pass only the register offset as the
> WRITE_S argument. When pa_base is not 64K aligned, its low 16 bits are
> lost and the write lands at (pa_base & ~0xffff) + offset, while the
> packet still runs to EOC without error.
>
> Fold pa_base + offset into both halves, so the SPR gets
> CMDQ_ADDR_HIGH(pa_base + offset) and the WRITE_S argument gets
> CMDQ_ADDR_LOW(pa_base + offset).
>
> Fixes: 40dc5bbad63b ("soc: mediatek: mtk-cmdq: Extend cmdq_pkt_write API =
for SoCs without subsys ID")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---
>  drivers/soc/mediatek/mtk-cmdq-helper.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)

Reviewed-by: Fei Shao <fshao@chromium.org>

