Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D4F606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 11:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V1qfvRVG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEiGhBjd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=; b=V1qfvRVGPbwMsA6s0OdqyRNsdz
	fcg1NMflqg3Hh3l+msdZjJCyxqTmLCNpuGdIsUjO7T4CtSiY81uVp6HcSMEj4QNqhHrpXrH8F90FQ
	MhhdTVlcsBaU5U2cLdaCDAp497AwB4/GL5qwb23Wv2Rk0hJWCIkoADS2JpqV04/zQIZz/hJ42vzGs
	A4gPweBnGrN2FGXqAJAz0KGRTwFO28xX4aNSsQKSLPrX6qKZ5TqqWim7PkBldiByPBaOt3OKUg8Gw
	CRpgu+IQnQkbzFP9MzJVNlZlizZNHZsQoN2mwW3eOmhRN3UmoYNeAl9qA6hajUzhlGhkTuuRiN8Qh
	cVgD6ZhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVo7-000000027Kn-282m;
	Fri, 18 Dec 2026 11:07:30 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVmd-00000002769-1E8f
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 11:06:23 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f47a86637fso10273625ad.1
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 03:05:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591951; cv=none;
        d=google.com; s=arc-20260327;
        b=jtDP5aENyY4SJ5mTCeISUGbcy/xIfqRJ9LvoG8V9MfYHs0313XRWQdnfcYmNGCnhmH
         Qh+gKaRkJe8N89ND0QLLatDvKBn9SvpXUZLEaHoncU6lkiSnuYUmtaSHJDmhAB69x7OD
         ye0R5PQdBPmsrQtArFLlX5qgIRWqGVPK0W305tUdqDCPtHRfFkgcJxIxTV9Hb88x3Z39
         RuLO7v4B5GL/GIEmWs19Uoyl3Xg5e3nutssNEjjEXPgkreZnrT6wYkAd6KozvBRfTMZC
         9T146hKTsYNb46KS7yeTL3ANy0mjeH77YzXlfmvXCirJKcgHWsWUqqOdToSCvKhCgu36
         NFUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        fh=iD6qAWpFjmzUZJRZzQ9i+bk6pgnXtN3pd161MAFUT1Q=;
        b=b4JIllVhHti8HeJ4nIK1Kv9rR0ekabs2DErjvYoDrZPujnxc/8lzU9qx4e+Dp9BosB
         +PJjFYePUL4Z7PdYvLiZA3CiWN6tg4ea/9Ez5duvscVjg6VyB8ST/Qi94UcCMv5Pkuz6
         8kl2YH27ZCAGOuCjyyp0syq08JvvFtNjmO6+Jt9EBTM7zRHKgPKQxs6uSbS+KEg8H77i
         Px3LLpAqmxcemP+ZgISwk0xBY7gUDtGBEAfYVpn7Baf2IS4d6Xr5R8Ednv5KE4RKYZ/A
         +DlozXHYGI9W/apDlpbZxIB8hXdLY26KM7MOa9KOMrpExlLg+BsqsDnuYxwsNMTHL3pH
         llew==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591951; x=1798196751; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=kEiGhBjdjB2jhyUzQpM8HzZiQjqlsUfOrol0ev3sQaDRs4kWAOlefUKejn8EBN0XE4
         I5JeGCuXezfk4Y4ZQogu1U7DzfimlDRQL2fXQLgoHA6cuQEn8aDZUiLlvc5+ar1RzeR6
         Z00bumqwIyRucp6yvQJiJ0fB7sRNvgi/S6hY1Hn1+MVHJpmuoX4EelHZDr83lEOeT10O
         3xUd4woGT9ef0/uUYAY2Aa1DP2oWnUwaPMPsBnCusQXlDpikT1f5BrNkLOAw7hm2nW9A
         Vt7DdtU+PcrxtHhmZQKcDJNo6d6dceC1YnZ4eeIkovcjpl3ZEjN6J0rbWFrLkeq0j4gc
         qEgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591951; x=1798196751;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=rnyBtpq/caWXcfc0twGWOoizfPViMMozhDW2hUixWrpEUXtVBR6MqQHl1SyAFasbAy
         iJcSrMmJuPpDfZLMTyzyY6x0as7i1qBy7n1uHsDziAp+bAl/FYkmeftpx8qlHm/TC+ma
         MBKkaj9q735TIg+3LDhMpAv8bH+2BcAHJNgguLvdv97i1/G1ljT6/fFpSkydjnonR51H
         3f7Yb58hCOx+Z5tsAL2jJYomRQwsAT4iJZLg3b+vKeApq/FA+JuflOzxJeuZs5Mg+TwN
         rrFhXXLspn4sOs1a/4pRBmu12Ysu4MGX1FtTaLsnJYiGLbV+vfYY96DNLGXfx1qXNxdD
         YLRg==
X-Forwarded-Encrypted: i=1; AL+hErGHSHIqV5AXoTpflAUVzqzm7Os1E1F/8QlZsvRZw35PuTupWMpJCJcxf790wmdpxOUdRn+PgLDlNxQK0qSwYQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHE/6rJsK+kcqQRx+b6Z//xLmkJCBOdb3A1NMauM2I5Mrn8dKO1
	6bhQ+7oieZXkvWhilnaSre9GmiFiibVpBuBfvO3JEf/W1sa0thq0PYvKbIclrCTOrLFlb0Le/8f
	CdkBN2GCykZgrZERlAZPVbZpGq5jUjHI=
X-Gm-Gg: AZFdTZevFjV2ri2fas92hpkcd9scPD4VNqnPUioZg9vPJe0zVp7HMKipugKBbIcWJPa
	jv38dCJSxqOv5Em0HrQuWA9cOqyjozh6tt8EhTdmOhtFg4zW3m5WeeiqM1RrF6UH8XKL8n6LW4s
	4w4YXKNThHbbHzX0HrQqU6AjNYvjkaIzys479YOSQFLSSnZzfJG3kvOEYRz0VKxlhHott3BjDQT
	+jsro3x3YJwgLclEKxPthjdf5xapouND/myn/+0pokAC2MHCP0IIyj+ZArUsbxdL8UH5aSwKAG+
	EadR9qvshG4962B/2f/6R3Kt/RtMX7NVg+Ke5UEjQNx5HEkah1sjcfpaYPqA2LXJtvTgrEmk27z
	LbWMEoNCgC1r26yRmWanEcFh1lgxZVty36p5YtjfS4xiT8SPORu0wAE53z7Cvkoi8GB+9B0FZYl
	tMBP7Ym6ROUgs5GMHBJAe0UV4mZRbGkTisHzFbePInxsEMb45Pio6Tr4+aPKEVbgcaczV9mQ==
X-Received: by 2002:a17:903:32c8:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f548ca3877mr48277615ad.54.1797591951296; Fri, 18 Dec 2026
 03:05:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com> <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 18 Dec 2026 18:05:39 +0700
X-Gm-Features: Aa3M54o7XNjPBuHEhdoKJgNFPA3g5lLHpMvht0EfvdoMRlBdxLqDq0PM_Xwlwdw
Message-ID: <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_030612_606261_8E3D1BEB 
X-CRM114-Status: GOOD (  13.65  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> @@ -111,10 +111,14 @@ static int mt8192_afe_gpio_select(struct device *dev,
>                 return -EINVAL;
>         }
>
> +       /*
> +        * Boards that set the audio pins up once, with a default pinctrl
> +        * state, have no per-function states: nothing to switch then.
> +        */
>         if (!aud_gpios[type].gpio_prepare) {
> -               dev_warn(dev, "%s(), error, gpio type %d not prepared\n",
> -                        __func__, type);
> -               return -EIO;
> +               dev_dbg(dev, "%s(), gpio type %d not defined, skipped\n",
> +                       __func__, type);
> +               return 0;
>         }
>

Thanks for the fix, skipping undefined states makes sense to me.

One small question: gpio_prepare is also false when a pin state is
misspelled in the DT, since the lookup failure is only logged with
dev_dbg(). I wonder if returning 0 here could hide such a mistake?

Best regards,
Phuc

