Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B79C606A683
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 12:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zxAKB29N;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3UyHZN+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=; b=zxAKB29N6A5RlX
	3wlrTxLIiX27yBaqjILUTPY2fcDl3t+aPiyDlaUZ+meolQoaKGIUv/sWcmvG1VkjmWp2y/N79IVQv
	6K91HF3d6OqYCc6XwudQXolwD38CIpSWhtJO9OJ+96B8CK44c2XBUkb8Fgc9VhHrZ/fDoqF/TqFTC
	7ryh7LeKWjLSETKVV75jZhZ8vB+VXfP9yvo3PjTy/gIQmBkc8wJ7vRfGsNEqS5oxlNy0xWzPx9Sib
	FLogmz7OQk0olK8JF9FHpY4JvGWpGpmf9CrGgezuB7bGBj0I79YXg9KOKVXB6XaxB+v2+yahSN0OO
	Op4VkDqGej44AjtOqqdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyB8-00000002VLj-3h4N;
	Sat, 02 Jan 2027 12:25:46 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjyB6-00000002VKz-0bxB
	for linux-mediatek@lists.infradead.org;
	Sat, 02 Jan 2027 12:25:46 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so78386485e9.2
        for <linux-mediatek@lists.infradead.org>; Sat, 02 Jan 2027 04:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892742; x=1799497542; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
        b=i3UyHZN+/nCCGmtpyVvUGgmr/1IB6lg9t/fxm9Ehotg6x1xSDh08fGHUCfuj4Yxzq9
         hlLO6/FojwsDd66/v65/5HiowHq2LWU6nNXUW9gUikwTHyb/Ulg/uvW9VbSRKlGHu/KO
         6KCa0s/GU4VUhh7e8Zq8+cgIUgoCIxcU6ybwZffeRKccduqBG722zCTiDuxc7COjnLJi
         cW9Wu+jg7h7+zimZIOBkROCAQYuJaBHjBxe+oHv7p/3h51dgt0CLnaMCcyQitV/8PVcZ
         zxMuCHgsfPr5pmCvMm9IY8rkevzVPGOHums7DBxQB0Kx7BxHYiKb9X9rcifoWclkC1Iq
         fvpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892742; x=1799497542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
        b=Ncls49oRXT3Pij1J8nHE/wOXvxTFUKsgiUyWL4eHcu0usTFVba6dOvJVG6FJzQS1tn
         0M4Z6wCyiL2llHuojUbGZqgcOYKjnV113ipEvoT7RWx+l7EHEddSMLMkPKu/A8zuysNP
         ZIglNx73IUSAGyrwQNQe4eQ5opj/xx1cmDMdJBbK/AVHOFo+9eHTjZMfihwglgReCwDD
         bcUo6LKMZqVBnD9I6yBYQf/tfTUYA+D7BQ3B2hyvStWgQ6HMeogMFY7n46Ad2T6WGsw1
         NslgTcxm4QNmx5UvrOEQg4Z6ec7PIxdjS26JWtSwB6MYoOrqHJBGAcobcBKzO463ib44
         LRUg==
X-Forwarded-Encrypted: i=1; AL+hErE7yBu19lnw+OluS5L6mjtWyvxJG3IxhHSoCwIXHLwS6nRMptoyMdW7xVwIEsjikuLX8ohYD/CRUL+D/Rn55Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uHXwHZYGbDhxP9zjey4TnbEagVDjZPNCeP9vlSOqX/OPFTMqf9S
	pVFMD77qk1GmcLVkjMzxvVPeEjT7DKdaUCylJNj8ODVPpFjxwZ+EsbaL
X-Gm-Gg: AZFdTZcfmnwp3UlSMtaEE9jhELau11vi+D/kqOXFehlO7qIRNzPvMinpmY/2plBrpS4
	2QWEf96WQS2Y3nnvbqWlUMP97Bkr6bXG9DMVPjSouQe/fT27ABqvDikhZRjq3UuIon+sdtyGkVd
	vuf7TMsk7c0FyBpiHtqDHnBXglmmzKJeXy02XKtz+bmldfV50YcytY2YHFpEKNJpjqhJN0x22rv
	qvP491rTTTUTKGzva4VUk1P+qkESKoTzHC1Nvy+iRyc1ev+WSACY1GjrA7b8CtgjNaKeocKdKaR
	Qc9NwPTkGd6qH4yvUUrCSkqen1x1LxcSyIcGDFjqNj7+32oR1gSUASMCI+J4DHPpoMLY8P/h6GK
	JcY/tZ2jOkLWYaf5E3sSw1U3BH6zb7YpN7V+ejSJ4ry2hQTnOREt4CZMsUXj6daG5z/Y9UC3+Md
	7yvjMgEYNCG44zVyKmJeBZLXDMyIiW/Y6f54dAI+iTMdWCWavXGruCp+poc1gsEGtdv/WfL0kmo
	H1/Cvpv7a9LMcaHZR+O0eczf5F3XJFz81ufTAaPOlpUVold18huEzB933T8fAZtQ7S86cxjaO/3
	pEVr/yW78Pgjp65mIPrPgxcGxILkx+qTigwfXsFitB2ujGiNeogYIql8rEuYVRQUYHjnrcrPWRx
	OMiO71q8mqg==
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr334964995e9.7.1798892741684;
        Sat, 02 Jan 2027 04:25:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm1061796925e9.11.2027.01.02.04.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:25:41 -0800 (PST)
Date: Sat, 2 Jan 2027 12:25:40 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson
 <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Thorsten Blum <thorsten.blum@toblux.com>, linux-mmc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mmc: mtk-sd: use min_t(u64, ...) when setting timeouts
Message-ID: <20270102122540.179a6110@pumpkin>
In-Reply-To: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
References: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_042544_232842_4CCD5E9A 
X-CRM114-Status: GOOD (  17.68  )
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  2 Jan 2027 18:13:25 +0800
Jingyi Sun <1045704958@qq.com> wrote:

> msdc_timeout_cal() returns a u64 timeout value. Commit e634d9873bb1
> ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()") replaced the
> 64-bit comparisons `(u32)(timeout > 255 ? 255 : timeout)` and
> `(u32)(timeout > 8191 ? 8191 : timeout)` with `min_t(u32, timeout, 255)`
> and `min_t(u32, timeout, 8191)`.
> 
> Because min_t(u32, ...) casts both operands to u32 before comparing, any
> u64 timeout exceeding U32_MAX has its upper 32 bits silently truncated
> prior to clamping, which can wrap a large timeout into a small value (or
> zero) instead of saturating at 255 or 8191.
> 
> Use min_t(u64, ...) so the comparison is performed in 64-bit width before
> passing the bounded value to sdr_set_field().

Just use min().

David

> 
> Fixes: e634d9873bb1 ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  drivers/mmc/host/mtk-sd.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
> index c9c636755388..a8eece861ff0 100644
> --- a/drivers/mmc/host/mtk-sd.c
> +++ b/drivers/mmc/host/mtk-sd.c
> @@ -930,7 +930,7 @@ static void msdc_set_timeout(struct msdc_host *host, u64 ns, u64 clks)
>  
>  	timeout = msdc_timeout_cal(host, ns, clks);
>  	sdr_set_field(host->base + SDC_CFG, SDC_CFG_DTOC,
> -		      min_t(u32, timeout, 255));
> +		      min_t(u64, timeout, 255));
>  }
>  
>  static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
> @@ -939,7 +939,7 @@ static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
>  
>  	timeout = msdc_timeout_cal(host, ns, clks);
>  	sdr_set_field(host->base + SDC_CFG, SDC_CFG_WRDTOC,
> -		      min_t(u32, timeout, 8191));
> +		      min_t(u64, timeout, 8191));
>  }
>  
>  static void msdc_gate_clock(struct msdc_host *host)


