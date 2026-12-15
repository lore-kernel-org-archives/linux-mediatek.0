Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB78606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 17:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pI1aNIDg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZmHnmvv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=; b=pI1aNIDgd7Nsnt
	U8ORy2Vd9u9b6OYCf7XI3VJeJ2Q/ziNhqmaNVK99ywYLLCJkQnNnoTFbUn57E2Fo5FQjJoY9ckoot
	AQz/A2x2hsuy96l/H0AtJ18uZedyO+QvMqv8srL9MQULssLD8rj1jOqzTEYF4qf8bA91rWBw3sw8z
	VrySEfTCcksQMGyuJKHMigV/WpVKe7z3bklYlsUoQav14Dwbh6Q6kpS2Iutd/Trte/p3AtK1d5JjR
	eRbeOBPzO8jxvlLFAP57ggG6MEWG46qDdofPAorZtxVZ/PCwCqs5WH3Qt5EC3uHFsEHM11UCO2Y2z
	5GhOOYXMMCpJcJNQdfTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVxD-0000000BDzi-2xOq;
	Tue, 15 Dec 2026 17:04:43 +0000
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVxA-0000000BDyp-0jCb
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 17:04:42 +0000
Received: by mail-yw1-x112b.google.com with SMTP id 00721157ae682-8b0d126f631so10082327b3.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 09:04:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354278; cv=none;
        d=google.com; s=arc-20260327;
        b=J06hcxQNsjI+XiWHCub7n6icHbRt72kj2jO1kup49EokeYL4ltLR1LssVNTq35ec+Z
         zuPfE1VciIPZxs47n/TGUqSYgnAESz+xogdWvg4PL8I9nef1hIChuLkfyMY+OxsT7DbA
         8tATR9UDgIXGLtE7SFId4gzRfXSVxX7bG5Z2slShr51KHnPq73CbWF/aDKoUr+vR6e3m
         WFYfUr/aX7Gr5/iUwQyHdVqFDQGemvbZQ9l6YsA5o0ZprEyWmpPtKsT9lhc9zZaXueih
         BSucWSlvJdHx66MctqoGN2jLk+PlPykw9XAUPkjKPeAHy+sdWhHg3RmdCtS8MY+4Lrfw
         2LAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        fh=fcqAi0sA/TNJJrQf4+SZ9VQ9Y5fhiQPmbHEZMUOW6IY=;
        b=XQTRBgaBmDaE9ZL3leHG4w6ALdl66YwuYpATWhH+nP4MsfrYRRVnMD6XssFcoJ7X8w
         M/ekJXPnhfv6L169Tso35X4dBEPjs337cZq5zboiFfgaqefHCnaCl2H8UPWRvDOPefvq
         +16EUfO8QkzgaAtgw8bngQnDIP99ycHmOEsOgA7s65gZI2MkTBkJ2d6LZJl4ztTpHye/
         QJlR4422TEE3njoPa3q6yneK6XgwMJoUgy+buT3BBQN0Fsa227rM6tgGx1W13q/hPaTU
         7LL6CvtZ3V4ZL6aa18/DlnTnIihZBNGd8sQuET3LetWBsFwI8GF/PrnC8O7kMp5dXmqc
         5zKA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354278; x=1797959078; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=mZmHnmvv/ETHUiuuO7FTCzUbRy86NjF2uWqnCm8DvgVTNOtidJ6y69WEbD/qGqgPGS
         SaB1OJgR7dIjVw6Mrv+V7WRbfayTcvLeGuUP/P0GrDNTP2GwUPA+W8f7Xlo8IZkAUkzl
         zZpu86W+lqbqp31mZEoXBaOiQKZxxcdwBuWdH3hbFebAWXQvzM4Tml/8llJ9ci+goutD
         0UtSgYqfWDL+OnJUg4G8MHvWMkOu3zrYbBGMjLhC+fGX6kg0PcL3gjvoTe/SPoAysnrA
         xQYZnZn0sbwI8wfSfVM3YAgWtbunfOyms0n0gHhCyrZwc9smNY8cUn5dlL77rw+0+hne
         H/YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354278; x=1797959078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=jJ6K4sPKA7V74QbpCEe3H1UU5Q0mv4bUsG8BJTvqRG8ioxWBxmwfB2iMny7WdCFe0q
         rGFBd0mHObQUNAGNc9bKmIHC1PZSDDuNrJxFgmdjKRabU5piU1ZOhwiAmfA7Czt+yn9P
         Jdp932YLbs4fLkGAo0F2sA7lYK+ytBYUBYoUdRQ0/ej5n+lMcebJxjITReQ57y8lKtV7
         v6jkonPNeAqiVK4ViAOHmvbNcPsKxWmrWQ0cw5qAIFOlaa87Xi12l7wPQBppZ+J6JznN
         /KA00FQhIuWvbHRb95PmTyzIRwdPdqUK/KjkxyucK8Z6ZQQL7WB3XgC2nCxKgN6q8vSj
         HkQQ==
X-Forwarded-Encrypted: i=1; AL+hErGTl71xQfYS+a4ztMpBJFGkl2ET0W1C83StcPLezm6bwpZc6ZV7rjkPA1bprvB/+ItnXINgFUBc+S1ouHudsA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEXDZl6PsJ6ibARPudnMh1jznu/0h/cWcbcCGAb0uelyjuMJIOf
	8DvTpitsBnS+aV4ShVXhBxSKvhToo4iaBOfmX5VksLxIrpd9XoLGyn0+e+fNuuKEC1w4zcutv6R
	ueJdFOmGKNleqVjYhN0laCiW6Fvj28n4=
X-Gm-Gg: AZFdTZekmpRY8sv23pZiU1IVThUVsadNT1/T3SREQdDDW4R9E8ycSAMwGWi1gTxOvfA
	pRn0MIjAWhY2o7AACmknST9RiO/5GYrn8TDbbotS0d7nLRIhcTFEhweezIBtq4HE3MEH6nawTJ/
	U8TBp23TKMr9h9NNDxTmKZ4MOtzt7Vh8FPCXZxEIdObBLQrxDDfOpxRxPc5K4U6aiovJkatr2q4
	g9PvgKGd/8wgwPSm1QvDtT3Ejp6H4Tog8mISVHPHcJfh84Fg+hxFanmAxfJk6gynQpjCUe48vQm
	kd+HKjCtM72XcU9jeaI5ZMPzp0SFLVmCdtYC/rfs3dFrl4CD4j9C9OplyLeHBhDTCcZyYi0QtK1
	gBJrTEfoojmJcDcfvDjIehIH1hidq7VKdZMWnZ7kYk7qXtrli2BIoEy5tAOIE35wBspYCV+2M2u
	sV
X-Received: by 2002:a05:690c:c511:b0:8b0:aba3:a3e2 with SMTP id
 00721157ae682-8b7778546e7mr48112107b3.37.1797354277871; Tue, 15 Dec 2026
 09:04:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
In-Reply-To: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 02:04:28 +0900
X-Gm-Features: Aa3M54rk5l6nMOUW4CJ6mig4X6vRR1xDCKpM_QUr0cxnu95fanPyG0kI2o5r1WQ
Message-ID: <CAKr_iV4fwV_4o3d1B6RKjAY8VKZ2TukDk26uFsVfpp=E_Mdkog@mail.gmail.com>
Subject: Re: [PATCH 0/6] Add raw camera capture for the MediaTek MT6983
To: venkat.yadlapati@yahoo.com
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_090440_280351_A4D815A0 
X-CRM114-Status: GOOD (  14.84  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Venkat,

On Sun, Dec 13, 2026 at 5:39=E2=80=AFPM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> Raw capture through the SENINF CSI-2 receivers and CAMSV DMA engines of
> the MT6983 (Dimensity 9000), the HI1336 rear sensor and the AW36515
> flash of the OnePlus Pad. The image signal processor isn't used.
>
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> Venkat Yadlapati (6):
>       dt-bindings: leds: Add Awinic AW36515
>       leds: flash: Add Awinic AW36515
>       dt-bindings: media: i2c: Add SK Hynix HI1336
>       media: i2c: Add SK Hynix HI1336
>       dt-bindings: media: Add the MediaTek MT6983 SENINF and CAMSV
>       media: mediatek: Add MT6983 raw camera capture
>
>  .../devicetree/bindings/leds/awinic,aw36515.yaml   |   72 ++
>  .../bindings/media/i2c/hynix,hi1336.yaml           |   73 ++
>  .../bindings/media/mediatek,mt6983-camsv.yaml      |   68 ++
>  .../bindings/media/mediatek,mt6983-seninf.yaml     |   85 ++
>  MAINTAINERS                                        |   22 +
>  drivers/leds/flash/Kconfig                         |   14 +
>  drivers/leds/flash/Makefile                        |    1 +
>  drivers/leds/flash/leds-aw36515.c                  |  392 ++++++++
>  drivers/media/i2c/Kconfig                          |   11 +
>  drivers/media/i2c/Makefile                         |    1 +
>  drivers/media/i2c/hi1336-regs.h                    | 1026 ++++++++++++++=
+++++
>  drivers/media/i2c/hi1336.c                         |  470 +++++++++
>  drivers/media/platform/mediatek/Kconfig            |    1 +
>  drivers/media/platform/mediatek/Makefile           |    1 +
>  drivers/media/platform/mediatek/isp7/Kconfig       |   14 +
>  drivers/media/platform/mediatek/isp7/Makefile      |    3 +
>  .../media/platform/mediatek/isp7/mtk-isp7-camsv.c  | 1036 ++++++++++++++=
++++++
>  .../media/platform/mediatek/isp7/mtk-isp7-seninf.c |  395 ++++++++
>  drivers/media/platform/mediatek/isp7/mtk-isp7.h    |   21 +
>  19 files changed, 3706 insertions(+)

There is already ongoing work for MediaTek SENINF and CAMSV support
(targeting ISP 3.0 / MT8365) [1].
Although MT6983 has newer ISP hardware, many parts of that series seem
useful.
Have you had a chance to look at it?

Also, AW36515 and HI1336 patches are not related to MediaTek camsys
so they should be sent in different series.

As someone working on MT6589 mainline, I am happy to see MediaTek
support in mainline kernel being expanded. However, the recent volume
of patch submissions (not only yours) is exceeding the capacity of our
busy maintainers.

[1] https://lore.kernel.org/linux-mediatek/20250122-add-mtk-isp-3-0-support=
-v8-0-a3d3731eef45@baylibre.com/

Best regards,
Akari

