Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4AA606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 10:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aYYC5U7n;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foWPfB6z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pLK36sf99+qZl5sJyXYlu0GHL3DnlRIjFXa45tVxFKo=; b=aYYC5U7n0fTWxlVlDpyaTjf4HN
	GxqF0YBKhxybys5Vix3MjEIQAPY17u12S37WMq7bTKPUu7Kktse1Wvfbs6GeGGtMfhD8DrYh1Fxyj
	3tjKZ2RnXswvx0h3dtNax+q5sk94yOkQoP9HGckHTA/FiepeFazRqX2mF5hAdtMTBIvDRxV0zC8rk
	ITPpCf70Vhp/znjqM7e8GlrS6tLkMYxvcgVR4lq7wcuIEiUXdD4FwzMQcyr/QsOEJCGE/8Dp4VMTv
	yZNj7GQ4VrJNA0gRWeVj3RObT/6bLdlLi/xmrETdlm4RYvgRqQbXfROStqPaPn3adji8q+Ry31eXX
	aznRstJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDkk-000000000O5-1veD;
	Thu, 31 Dec 2026 10:51:26 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDkb-000000000NZ-16d5
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 10:51:24 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4850306f8f.3
        for <linux-mediatek@lists.infradead.org>; Thu, 31 Dec 2026 02:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798714274; cv=none;
        d=google.com; s=arc-20260327;
        b=UDMLH7NEqLfeTyoxGooCKiBaUBqYG5syAxTzpo6WLB+uS3V1qMQSyLBVLutxVGO59u
         qCzhu5goF5/0BB9Fvj4ljwek2UAdC6jGKPmQgYEochbQVlaM1Krdq0MFqt8bYuIaWKPt
         SVnisNEc+gsRY/yflT5NyCaeLO+JxIN0qA151oAcN/Cllkrukm/d2TAs2sggTT0CRpqF
         /PFawEjYprsfOsfkKALf567aOfqo1tiyoMKmeGzCfgBIrNg9ffijTySwNhZkd6ASQZUC
         1ZxYZdRpqOCrIesPp7lDP0yQ/VE4Kc2mXPJw8XD7nWu9NaZK16CGPgZuq9sfDUHqUlN9
         zopA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pLK36sf99+qZl5sJyXYlu0GHL3DnlRIjFXa45tVxFKo=;
        fh=FlYkQ/QwGSxzZn9j3sT2cKSCcfe0xjThcmrvrVG5Hro=;
        b=fcEMq64l/ieqSrGkGGfKKI9lynKmBFvZaSyda5qzlHjXWVzfEdmhyyESJ8iETT9Xj9
         pqOboMa7EbUsUsCOzlrd7XbCQR9UE89ahYMl8cSA6Fdz4HJ1hYerL+/l7mZ0XW/Ka/Gn
         J/74pe5E2Hx3v4GCnVrqGkzu+5/Ms00pCNcHdljn5MtA63r55dzIveXS/s7COfmtOuG1
         xIWOUpdAs40iWyC+tjPj4CcyLTwTV4GF+Q6zzKsYnXauWHws6ayEFWK8mMCBsePwuNso
         k+Q3r3hbB6/BqrKL5ZPzLCxBaaGXbrxm6ao2TdGgOnoxPgFa87YJkAd5Hp9V/q34v39J
         P8xQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714274; x=1799319074; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLK36sf99+qZl5sJyXYlu0GHL3DnlRIjFXa45tVxFKo=;
        b=foWPfB6zCRNQJUBiCGbfdVnd4moegLzL8JuedIp2MCaV4ql7sKQjdxClvIYqFp4QPU
         lUJp9s7EQKTegetBed4Y+pVhVGVTzG+8hlQzeyHqC2AYXi7sn/ZKlwSXPhZzKwWf1R9O
         tATZ9X3DLKzqD18SHjVInc8rU9KaSwZAYKtz/7+8aJulqeZf6QoxZmGuvfTpyJ28AxKN
         DphW1zim2q1P4ICsTgVBJb9tm2VAt91Ly1+/bwu8jF4li14sNt9x/nySf3BRvnLYrv7G
         YcAryvjgKsVkuUel62u5uKVqG8mXQhpCfEXZf9WxOau0oLCXe9DtaohAC6kC4dmGf/h6
         9zBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714274; x=1799319074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pLK36sf99+qZl5sJyXYlu0GHL3DnlRIjFXa45tVxFKo=;
        b=KwM0yqEutocXr0NNg75LlB+seZw33zaVWP3JC0oSgay1Mit0Z+tuQWrjSNAPe0qBAp
         ANyrhLyb10gNsKRJz1jnnhuRdxD0drHSYzvPgl5FOtqWa1E3dqCgoa9yhc5SlUzX0S/n
         5X3LL/W7597rwzZkFGi4TV81Ayqsn+1oKh72eRHIql26m41QlqKr9NOdINdkElCPSGvJ
         fc3rmjieyRX3pM5XdhOekqi7DC6sgqrSjDW5K4xO0IwUYmFoV+PwAMXLQ3uey43jGRn+
         lMnP9c1qGaQlOv4eDwaJJR8fon5meiZ9xo1E6K3c148kVO+Iy+DUg5mN02Sp8x7D99rO
         HYcg==
X-Forwarded-Encrypted: i=1; AL+hErEVCpW2mqPbiY3KnrrawChEWxq/nlgAzaorWdcIiSe7jWdRo/S+zkPJBIyQs3BC+b/5IMUZisjsJF5wM2Ra2A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGUmlqg5pD3e3duxxJK+USju0LA6CD/eDqQhf2JSpq8l8elRr/4
	bTUaPO0jBV/suPf35wo4rdP2lYf7EyXZ+NEe5bfoQdRXCFdDNECsKoLqpB0xZ5ujOQwjAIX3B9j
	JWisIGwiUg7VSk3nl2npnzfBlmPndrjs=
X-Gm-Gg: AZFdTZcepZn8OgunQS7axi+w6reN/+R6GGZLUs+R5oe7lxHSySoy9Z7A83IrOQCIMpL
	FRciMv5RrjF7SSdVTSDPZ1MYZa4L/5KHAjFCH63XcjuLnzaAJW0QuTfeNUqLupII/RAhuemdEX7
	Xwwlnb/zmj2XpLpufhGjLSZoklZ1U4H+i7itPtkFakeVvaWy80Eq5q0uUCudAfKZQo3//rRUbP9
	D5wkl8EX78ROtOUnbNC6ewsVJrRkroAWpc9riCH8Nbh70HqrwmTMSxIhJfU0eGy39qi3TpZwHa2
	qTZiFzuG78ACYPa4BYpoL1gjcLGzeR1KrZqTj0jznACBGyf9wK0R9a4vO3hTdXUZ5F2se0NNYFc
	Ww3mlXjhuz0dvRVSxISYZg3XOplSOwyE8lnvMu6jRZ7VqmDYK9YzwCQ2sQDjj/CKzQWJCJQ==
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id
 5b1f17b1804b1-4bdcf8bea62mr443865555e9.32.1798714274159; Thu, 31 Dec 2026
 02:51:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261231080504.1061191-1-MeiChia.Chiu@mediatek.com> <CALSZ6VZEdF5yu6swRwCihDUeTWnVPbo-eiFkGDZtPJvfxEK9oA@mail.gmail.com>
In-Reply-To: <CALSZ6VZEdF5yu6swRwCihDUeTWnVPbo-eiFkGDZtPJvfxEK9oA@mail.gmail.com>
From: Christoph Krapp <achterin@gmail.com>
Date: Thu, 31 Dec 2026 11:51:02 +0100
X-Gm-Features: Aa3M54q0vvNssRgZRVliEjfqPVXvw6pUb-cPt1bCVAV-Q2rCdpuoIjvXbRcztGc
Message-ID: <CAEQ_PoyvkT7qxAFHje2sq7iwe0b3o5+q2Qyn=NGvZ5jroKkJvQ@mail.gmail.com>
Subject: Re: [PATCH mt76 0/3] wifi: mt76: fix the per-band LEDs of mt7996
To: Petr Wozniak <petr.wozniak@gmail.com>
Cc: MeiChia.Chiu@mediatek.com, nbd@nbd.name, lorenzo@kernel.org, 
	ryder.lee@mediatek.com, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	evelyn.tsai@mediatek.com, money.wang@mediatek.com, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_025118_469884_AF2BAD8D 
X-CRM114-Status: GOOD (  22.47  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi MeiChia, hi Petr,

> We are currently developing and validating a version for the per-band
> LEDs of mt7996 internally.
> [...]
> If you would like to try it before then, I can send you the patch
> off-list in the meantime

It is good to hear that you are already working on this. Yes, please send
me the patch. I can test it on my ASUS RT-BE59 (MT7991AV, 2.4 and 5 GHz),
which has a separate LED for each band. I will check:

- that both LEDs are registered and follow their own band
- that the LED goes off when only its band is disabled, and comes back on
  when the band is enabled again
- that no LED is left behind after unloading the driver

I will report the results back to you and am also happy to review and test
the version you post to the list.

> I have read all three patches and have no objections.
> [...]
> I have not run your patches on hardware yet. I will do that on the same
> board in January, including stopping and starting each band on its own,
> and send the results here.

Thank you, Petr. I have no hardware with three bands, so a test on the
BPI-R4 would help a lot.

> There is also an OpenWrt pull request that takes another approach, with a
> separate software trigger per radio.

https://github.com/openwrt/openwrt/pull/27398

I have only read the code, not tested it. The main difference is what the
LEDs react to:

- In my series, all bands share the mac80211 trigger, so the blink rate
  depends on the traffic of all bands together. The hardware does the
  blinking, and only when its own band transmits data. This should also
  work for traffic that is offloaded to the hardware, but I have not tested
  that.
- In the pull request, every radio has its own trigger, so the LED follows
  the traffic of its own band in both directions. The bytes are counted for
  each packet in the driver, so offloaded traffic is missed.

It may be possible to combine both: one trigger per band that takes the
traffic from the counters of the firmware instead of counting packets. With
WED active, mt7996_mac_work() already requests the tx and rx bytes of every
station twice a second (UNI_ALL_STA_TXRX_ADM_STAT), and they could be summed
up per band. This is only an idea, I have not tried it. I also do not know
if these counters include the traffic that is not offloaded.

MeiChia, do you know if they do, and how does your version handle this?

The pull request and my series also name the LEDs differently. The pull
request names all of them mt76-phyN-radioM, including the first one. My
series keeps mt76-phyN for the first band, so that existing configurations
continue to work, and only adds the band index for the others, e.g.
mt76-phy0.1.

Best regards,
Christoph

