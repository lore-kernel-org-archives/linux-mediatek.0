Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285E4606A321
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 21:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J6vmDXHv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dE4Y1bO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=; b=J6vmDXHvdfLe2+aMAy0lF2knog
	vaAJ3Twcj6n/nMWvWHf3+eXgszXikps22oArXXj7C+fk2AAoEm3Nob/b6EwuRiZe3Hryq1ptk1peh
	te9rflWAcCWyXCuykyaLptu9DgPEy+JkESeU5SQly5eZ34YhrYlMHZPQ5/ruDpe6lUVw0tueOVFYw
	IAGZpN+q4/o5QYKFa1iVDIGdDs0Y/jm0PwvlPvr8WM1iKpaw3/0MKs4Dp4R3LhMvb0Tah3ThbklqY
	uldmTLlxnPiSRhMuFM66VgORWLDci30KZgre0r4Xz/8Sp9TL+8tRAcSR/xdilGuaF39f6hAgWhXFG
	lIDxWntA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZUH-00000000ErV-2mEr;
	Sat, 26 Dec 2026 21:39:37 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZUF-00000000Eqj-1VZz
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 21:39:36 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38ab8092b33so6676992eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 26 Dec 2026 13:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321174; x=1798925974; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=0dE4Y1bOIqJfv+BlhwkUtZBhzKFMcTGLEpRG7cJHQhcVMvsC3GwTqxhrs5hNfP3c4v
         BJ24SvtHcSnzdQbUE4P9Z3mh+mBiFakHx3DZTaUROCsK2GYW3ntVK4lbqBzR6xNsMwur
         EqBbnfig9hmxXXTsT/ZlkF6aOv+ZAl3lrnm4YqV88Sp1+TqXk/+o1GqWYjVc24dd496T
         DGoGz73F1/KobMKpUdAMUVElSC0PWJz0qJz+l+BdkA/ZAtrTvgQ39cF1AR3vAVm2EASU
         Am61krbmLXntvr1lsAJC+5WFBedwB3qVWNVBavUvxPGXqfRS5HEtxISOmLeIJzgZa4jy
         URsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321174; x=1798925974;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Czi6EwUEDroB+zbuUwdmBX8mLvqRkfehL3XGD4CqsA0=;
        b=sZnsGFN9HrLMFecxHRhIMZDmlQpntLdoB+8tehnzuHycrieyCk+IYJvQd3cUv29k3V
         1T7+GjqdRVEWC/rv3yP+kK5sRMy+8bYzNrB7pLDauiGBRqF2cLEJi9Te6hBkPQZKwOOv
         Iewtjv/hcP6Xqpz5FL3JdN4wq58yb6A18uu2iodktE1quz16dAlbNMf5RdZdEHhKPtNl
         8QzYLBiB/49KC0wXxV38lhPK5W6maqkAPaKkwl90CyvxtHSnS64o0dFup8sgMI6nyole
         ulLGE8Vw4eRKdgyG3DDaK2bjhKrpofKSDHiOU89pU1HZNLumdxjb1s2DZgVrB8MmdZLM
         L0Yw==
X-Forwarded-Encrypted: i=1; AL+hErEgkppja8SuvtIgUHHdudh+p8o84P8uQUnGFbqMeXSENmFnlEzbEPJ5bu3Rma7GSPwJzYLGdCLBRpfxyvYjcw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFJ2AA1e3Aw60R6zhDG/VwFagYOSGG9jxJCB+SQ+pQIDuRF5CjI
	gsoG6cTDm1sSYms4DjhDNs0PAc/8L5pncTkR5ntYdogYdTdjmIxltK/i
X-Gm-Gg: AZFdTZdzohkGclOwP32pukyfnQgJgIuuCM5R4xRio1KVvbYff6vswRDH+Oe7ufxPj2F
	j/ZhIAkcBa8gEajNEgvF3OWOU+8djkjW/1QNVgVrM2wXtAzLEPpGmGA8YW5SWBBIhXEOm2ALqjE
	+aZvpNU5zm/JwYq/ec+rN6kQuXiJ+DnnTQJVTM65VXDiTcANa6+p9Hq1rn3EHXZ/Gm23n2RiMtk
	/Ve8V3dHkHpp6Loak8PrxClRscWO7THQ/t+GIg/IqFqVDoWbNKmwWuILyb/VIYKCaNbUOxMl4DI
	ksrTBkd3ukmlwzGdyth0wrnfhTpfYfh/O0MCkw9pq7+WwzNucYYnbrZdJNvk3TaRbce/QPnfv/b
	+MpAwvsM2VXuKVsVm7zDmayD84Y7Jritqo/Xe4mx4JgbDGGfQ6xfO+oPlmdePEbCUKPS8l3aH8x
	qIUNygVI/fHS1ErMRuOesM4Uo1EatRQ3cI8BVRLhxlzN7cFhzmIiaVNjzI1tOhNBwMqX9dOGkjj
	mQ4RxTxVltn3fr/OZSy9vnkd32SVQjYuLWDSGfVRStFUpQZvt5P1bguuA2Zvf4d4WZhZ+dZWN/Q
	nH5ZalNdbkYrNpTQC8DNU1f3KsEiei9HGuvZFp5YAsVj00Ucm/erp7p4M1PC5ODKYwKEED8BZOc
	x21vuPMxmbRswFQ==
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr21401290eec.9.1798321174181;
        Sat, 26 Dec 2026 13:39:34 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm28498601eec.20.2026.12.26.13.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:39:33 -0800 (PST)
Date: Sat, 26 Dec 2026 13:39:33 -0800
Message-ID: <405e3f13529784cb852e5a11a01a1e1c@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/3] Input: mtk-pmic-keys - Tell press from release by the interrupt
In-Reply-To: <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_133935_435075_1F4842C9 
X-CRM114-Status: GOOD (  20.30  )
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

On Sun, Dec 13, 2026 at 02:04:20PM +0530, Venkat Yadlapati wrote:
> With separate press and release interrupts, the interrupt already says
> what happened. The debounced status read back may have changed again by
> the time the threaded handler runs, which is likely on a slow bus such
> as SPMI, and a quick press is then reported as two releases or two
> presses.
>
> Use the interrupt when there is a release interrupt.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
> index 6f14318f3b87..401e7143185e 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -207,11 +207,18 @@ static irqreturn_t mtk_pmic_keys_irq_handler_thread(int irq, void *data)
>  	struct mtk_pmic_keys_info *info = data;
>  	u32 key_deb, pressed;
>  
> -	regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> -
> -	key_deb &= info->regs->deb_mask;
> -
> -	pressed = !key_deb;
> +	/*
> +	 * With separate press and release interrupts the interrupt tells
> +	 * what happened; the debounced status may already have changed again
> +	 * by the time a slow bus (SPMI) gets to read it.
> +	 */
> +	if (info->irq_r > 0) {
> +		pressed = irq == info->irq;
> +	} else {
> +		regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
> +		key_deb &= info->regs->deb_mask;
> +		pressed = !key_deb;
> +	}
>  
>  	input_report_key(info->keys->input_dev, info->keycode, pressed);
>  	input_sync(info->keys->input_dev);

Sashiko's concern about IRQ ordering seems valid. Both
mt6358_irq_sp_handler() and the SPMI PMIC IRQ handler dispatch latched
bits in ascending order, so a quick release and re-press can run press
before release and leave the key stuck released while held.

Did you hit missed presses on regular taps, or mainly on power key
wakeup from s2idle? If MT6363_TOPSTATUS reflects live debounced state,
we could report the edge from the interrupt and then check deb_reg to
reconcile if the key has already moved to the opposite state.

Thanks.

-- 
Dmitry

