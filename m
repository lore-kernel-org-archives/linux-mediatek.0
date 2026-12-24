Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77D5606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 18:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1iIeW34K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELjsCvy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=; b=1iIeW34Kw3pQK0
	fyuOVuzzWadBeCMaPgMynVJTvlJ8QizsHp8kykepC8rwZ4u4wVMOb5N7efVlmV6rgpjYpYnw9PDDf
	2ZUYmo0aWvGBySi5qeWP0FQFLa9BVIE4N2nsLbJwo1GBkFw5YIVCxVhBeOSn+SEyVwY7hhP0L8rSX
	u73UzvSDNiSWCH57aBzX7YscJMvdhOWZVFUbdBtfcHBBuQClggRY93IHTQILmGnphn7DxcIZ4v0XI
	D94Gt8wVR9ldfMGNEFUg8BvVgJnN2zNfSHwNiNFtR2ZkhxIg4g+0DoK5yw9T+iwcX8tob+xSS519P
	CYz5p4b7Tr57FFpuE/8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnbk-0000000Fbma-3eWu;
	Thu, 24 Dec 2026 18:32:08 +0000
Received: from mail-oo2-x09.google.com ([2607:f8b0:4864:31::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnbi-0000000Fblp-02TK
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 18:32:07 +0000
Received: by mail-oo2-x09.google.com with SMTP id 46e09a7af769-866c38f15cbso50357a34.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 10:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137125; x=1798741925; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
        b=ELjsCvy+uqjShM3DVM87Djibm/jAWneCQEiuuddDNfAmqDnaTrHIBRMjvymZSxi74L
         aR+lSc5Kpk7npQQ2Rq81fthHMY3MTzXrK9Jfy0hwOeR6WoW37+gWbHof1uJNGI04xMp+
         7Hoh07vQ2HrBM4RoD7NVmKm1aPeL1vPOfhrBW0xjTwnx+OBWPc6wJ5nMVtH0dZpDp7H9
         qZuZy6F2ld9Eat1xwNB2jNh+Ohbq9igdHYRscKTBsFtLUc8exjZHtPxm9FBbk/YfXUmb
         csnnTH004cVBL0CTC317FlLWGhcK2c+f2M+oBFJA0Ad6cFNf66eVl3lb3Hym0+spvjj/
         hPUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137125; x=1798741925;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
        b=iZBj6+WcACXO593EisXm2nkyyib/kL6yI3GSbGl7g3EcT2SGKdiI5jW8GEqKOuxtxO
         mgBvAMKFaUvMrwoAaR8nYkJD1tGP6Jk3iDXJCIJutKTyw6JQR9PjOu0hH3wIFhbsrKp+
         bw2XlAT6spWCcqgEQnv8g9c5qwRcCzSG+rn53rd3Eeq6Mp0nqAVyfhcUb/hgYtQmzaMQ
         9UFbuaJrM+7S9irmDAbEXBZ07gZxxPfNunf+XQs5Plooj8imtdJUOq7oYoF+sn6ab208
         EUvHn2+C2sEgoj0IzSaWsIR1cDhnwTRz7elm/Q7+nlJO2LGsr0ZPFOxd+zO9yrWwocCL
         MKGQ==
X-Forwarded-Encrypted: i=1; AL+hErHiTyJm2RLidLqJq6pM1KTaalYkyGeeNlMEpZ8CXGV5mtNDgXe8Jo4p/auqDdp5a686ZJG3KueD7NNt3lr8VQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGJgZPoR+haw8jvONgbX5n71W1oGQ0wV0Yr9yDdOLER2X3oe5PK
	hSe9wJiT8KpyIhyX6whJebJhMR3ohdlxFtX7S3/eyjBaXhvBCigWQUw3
X-Gm-Gg: AZFdTZfXUqiO4Wa2i5zH3UFDRFjQt9q0PUOtkESRKVuwGuIObVpM9ZQI+GjLxIss414
	NyLgdA/3B8E1V7LYnjbKADvS2wwd/hgXOCEsPXVnboJyMuPAe7Q/LlKA92hOYQj0MHloSaQSDYS
	gbhZ5IIuw/WBpo0HjEn3UujKyhaAsC1hyPtslctTm6DDnWA9lnKxI+92nT+DpbiqvfmHtUpVd7J
	o1UDU1r7s1Rw666dQBtmlLM+4f0IOxCxSWuekZ1Or+02NiqZ6R/MYOhBiiJMxW59F/vYPJ9T/Ar
	tTCZ5V2FUjgte5mGpKPMqgbFDqBbD40VYBSwYA+PkE1JSwzQrO32+n8W0B1XpC44aF4/7EqsN/S
	xvkRP0dtG/rIxmyn7aQwXS47y6Iq9HyDE5LPPWGoEdRA+1/YLMxhRSO+lq+ZpylJwGnnPf1gGKx
	pUIhaHFzThPjJ6MhUeX/NLSd0DhUWwrNrrVasGPIEkQcBeYw2izDU5JYveEik/Bh6rEozyBm39d
	sAjmATwydYFzPLNzQgvIG6uQMywS/NPOGyuHJxI0hjpbdT5x5cLWXvPV9Pf1FwL0dq0qWJr9VDE
	UseYR5Tj+H37nNEXFco3H34ypToS/M27hPV5NN/bARi0Frug9y5gKcFcZA==
X-Received: by 2002:a05:6808:1903:b0:586:73a8:c8bc with SMTP id 5614622812f47-589a334e2bfmr6377601b6e.25.1798137124747;
        Thu, 24 Dec 2026 10:32:04 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664cfec9sm12696755b6e.9.2026.12.24.10.32.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:32:03 -0800 (PST)
Message-ID: <ad7b5701-4d8f-4554-9ddc-b97991da4fbc@gmail.com>
Date: Thu, 24 Dec 2026 12:32:00 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: lorenzo@kernel.org
Cc: angelogioacchino.delregno@collabora.com, deren.wu@mediatek.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org,
 matthias.bgg@gmail.com, nbd@nbd.name, ryanbrue.dev@gmail.com,
 ryder.lee@mediatek.com, sean.wang@mediatek.com, shayne.chen@mediatek.com,
 wang.zhao@mediatek.com
References: <ayZxR_p67epCvZUO@lore-desk>
Subject: Re: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <ayZxR_p67epCvZUO@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_103206_055079_663AB686 
X-CRM114-Status: UNSURE (   7.01  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

> >  static int mt7663s_resume(struct device *dev) > @@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev) > 
> mt76_worker_enable(&mdev->mt76.sdio.net_worker); > > err = 
> mt7615_mcu_set_drv_ctrl(mdev); > + 
> mt76_worker_enable(&mdev->mt76.tx_worker);
> why not before mt7615_mcu_set_drv_ctrl()?
>
> Regards,
> Lorenzo

No good reason. If it runs before the driver has the chip back, it only
queues the wake work, which waits on pm.mutex and does nothing more. I
will move it up to the other workers in v2.

Thanks,
Ryan Brue

