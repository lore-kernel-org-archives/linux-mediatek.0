Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F1D606A327
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 22:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qEmrzi7Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WjuaQei2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=; b=qEmrzi7Q+KOaepxffqghM8BQ0J
	ernimEDk7smxStqHL4L5OO8jJQj1v2StxhZxx/zM1aaHp6dmNi7BgwQOAjqnq8nSvwn83fx6k+uvY
	HOYRPEXKrRjstHFmYR3uyw5YJ/+RplsA4v5rB0FuHxAkws9/ytcEgNhKtuyGTKCck95lIPbapYYxn
	aSlASvcyvZvXp4eukak3egyieN6vKPnfV0O0yRjaS28+M+RSsEblyFot4YW6RGo19Ix1BXjjPopL0
	/mYCB6RLhmcn0tXT4/IatGArvMBjC1KcuiTvGTbacRVKcHESi1DNFTLvQ0tY/ObqsyluOK3PrcZdx
	cbwAy5Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWkD-00000009aoJ-320b;
	Tue, 01 Dec 2026 22:54:41 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWkA-00000009anv-2LR4
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 22:54:40 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6717993c88.1
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 14:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165677; x=1796770477; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=WjuaQei2Q4E3jynTStsuKypBa6MGnHJ4oUe8hvxbt/JRbqsxESxdIudZRf+uuarJ6Y
         9crxRfgHTXoc5Ir38+0mp3bWFp44psV0txrdQ+WVSuN+cf6XniWXF2ytq8umGIs0dCX8
         IcN5iwdtYlUzJdEeTRTGyNDaA67S4t2dn32ijtmLrT6WaHafkEMYt1TV0o4rXXTZx0wP
         JIadJy7SmJMzq0D9OFpFSt7KpwobYxHtfWgDT13jPJPWLQt2aCN81aNwsMphICx7iLIL
         sPwQnBl2ogACMn1j+SEa1xS+ILV5RasW8QqXf3wk8rycVVLeIwR8RJsUkVG/i59oq5kk
         c1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165677; x=1796770477;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=xkWDxIx0cMIt9xLlRc9J7kBvq+EHOimxDZX26hDO4590gJX3/vTV+XF2XsJ6ht9mqr
         RIzTufeUs5Jkxxbm9WGEhODzOMy1En2Jm6zlfSeKi00CIolNXww8alDXuw85fAvsFhiw
         CcGHC4F3zRIrWA2iQ4hSk03S+1YqwE4drCsc6UHo78UqjWYM5OE/A1B0lwVHpABlEaWY
         nbFxQIeN7HHt4jLW1oU0yRtxuYRn7b0vMUmlWen260F3oRJo47HLKiWgj0yXvUBx24NM
         +GJefTGwd31rU5VN9zR3ljP3SHXXVGa/pcR8MjWwN8qAJTeYeYNAcrWvQyP7SHCCAXVV
         fYuA==
X-Forwarded-Encrypted: i=1; AL+hErG31l8F0lY/vBtNxXmBG/graqMK2q0rK2R6+yKIrZntZzz10/KR9K6Arkl/cUZBVlni3VMA35Nzg7mPGwfNbw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8LhDQ3XKDbwSM0AacthzGDUaAISJ1g50Ckr6hv6IfzBFg9BWif
	BH9IKFIQ24YdKLGcdpNak0LEan4HfJci6t+xXKG8jZNPZmAHFJyeB+vF
X-Gm-Gg: AZFdTZcMzCZF50/wVbfyv4cV0gsfy4IF6qG4IoDEbibxb3Rc8T6b477eOlFZQSw9RxP
	pvBqNZZq6+YB4AccaSEnQpfdnU+ptZQ9FSlWB+TsbobIdCZmt8Izr2GUom8d2rpBNE5zRx8XBQT
	r0wqpUUcqkiLw6xLOppWqvxDdXggyO3ftU2/z9wCBPD2vms62QImN7a9/GtdWhQJpkNVlO1oxQ/
	wvdrncqNmktxqOcbLi1lhkhGNieIEklC+bgNX4SCMJwA+PCYp7zeQDbStw5Nt8DxFVPI9I/A4vB
	RyE74Q+zPFX4EfQKLaihH6lW6dJ7ZJtrxIeRaMWRl39kV6pA+N13CFcRdBPjbUxuU3/1o0lVxJt
	u8aT7fdydmotcvJdBh0UneVtTWsFoUJujZJP14zrrY7KPyJZO93b/G2x5ITN+xRerxzxLKkizVW
	nGU7lvL5Ac1Wm6wHJxgYoj1nU27CclqrALr4NyO8RdYl8m3Az9KUU8W4/vVxZhCbyB+/ydUeAJa
	cAXLn/kulnDE2081VgNqBcC27VUKRKTQrgOBkQoUYxQ+4P66tmg0kM9zRdZ8wKo58yDbSgJghJl
	2AQ4OPGZ4tO20ZC07+c0NkdHXTGRMvDOGQdywhn17OmGjA11rW+SZu4Ztim0KpGkdLHS
X-Received: by 2002:a05:701b:4502:10b0:1b5:3616:5968 with SMTP id a92af1059eb24-1b556898b59mr37877893c88.14.1796165677256;
        Tue, 01 Dec 2026 14:54:37 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm90659595c88.10.2026.12.01.14.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:54:36 -0800 (PST)
Date: Tue, 01 Dec 2026 14:54:35 -0800
Message-ID: <4649eef33d3524e43cf5ad871653f593@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Michał Kopeć <michal@nozomi.space>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	allencl_lin@hotmail.com,
	tylor_yang@himax.corp-partner.google.com,
	felix@kaechele.ca,
	dianders@chromium.org
Subject: Re: [PATCH v6 1/3] dt-bindings: input: Add Himax HX83102J touchscreen
In-Reply-To: <20261011181633.1778969-2-michal@nozomi.space>
References: <20261011181633.1778969-1-michal@nozomi.space> <20261011181633.1778969-2-michal@nozomi.space>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_145438_622358_18BFCCD0 
X-CRM114-Status: GOOD (  12.88  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michał,

On Sun, Oct 11, 2026 at 08:16:31PM +0200, Michał Kopeć wrote:
> Add the binding for the touch function of the Himax HX83102J, a touch
> and display driver integrated (TDDI) controller. The touch function is
> connected over SPI and shares the analog supplies and the reset of the
> display function, so it is powered and reset together with the panel
> and has to follow it.
>
> Co-developed-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Michał Kopeć <michal@nozomi.space>

There was also a patch posted earlier to support HX83102J over I2C with
Himax's custom non-HID firmware in himax_hx83112b:

https://lore.kernel.org/r/20250220130749.2019419-1-mastichi@gmail.com

That is the same silicon, just running different firmware and using a
much simpler binding like the other HX831xx parts in trivial-touch.yaml,
so taking bare "himax,hx83102j" here will cause a conflict in schema
checks.

Should we use a separate compatible for the SPI HID variant, similar to
"goodix,gt7986u-spifw" vs "goodix,gt7986u"?

https://lore.kernel.org/r/20241018020815.3098263-2-charles.goodix@gmail.com

Maybe "himax,hx83102j-spifw" or "himax,hx83102j-hid", depending on what
the DT maintainers prefer.

Thanks.

-- 
Dmitry

