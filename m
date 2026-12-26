Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A77606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 21:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hXHlTCPT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IObZ41AR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6RGJXeuBTy34FbY/4es4GLetQLzSOWRUFYDPJ15LY58=; b=hXHlTCPTGGtqnt8+chcd27dPgh
	vWWEkopNqpLilN0Ych8LfDCpZXUDAzt1KgmbKm3dI/pqJpZcMV/rZp1DdcmZHG1bHbaNdM/0tYfXm
	l3UecWw2cLnlFQrVeJzwqZ7phrrMpYFe1S1jGH/OmWGSqbB/mCOe2jjfppzMgJXbhWZ0P+yAUNudM
	iCImQAlu3NHYh/M5+lJ52OdejcNy3dXn1vJUBeA8nzHcpfC7AOQhqBbDWQ1ocf00TNeM0M52E5dkJ
	af4WMM0vKYmviHZW3dpnZPE2oPALTXmwcWz849rHbyfslv9r5kJ28lIrPAHopGk/CwTIBb2bPPfp7
	G/53WxTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZW6-00000000F0O-3X7t;
	Sat, 26 Dec 2026 21:41:30 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZW4-00000000Ezi-3iL7
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 21:41:29 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5d60183f9so3466852c88.1
        for <linux-mediatek@lists.infradead.org>; Sat, 26 Dec 2026 13:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321288; x=1798926088; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6RGJXeuBTy34FbY/4es4GLetQLzSOWRUFYDPJ15LY58=;
        b=IObZ41ARCq1JzAhV+4Y/i0DJp2GSOb0/gFogpJ91602gHNOTdx3jF3iRqNw2jp+4b6
         zItSMs247ZP+z3AQixVG3y3DsU6tIdOKoBZrGbHljXT3iBl/yewz6QE8V6ScTadsDGXk
         amrXWzTvZTobSwme9c5S9cluksIkS9F43eNyVM7ibElRAjwVbZ+RD43IJFqDBTwS8G+g
         xnASNevf9Cctu9oUB1i96slUs4qJmf+yejZt5n9DUvbQv82i+GpRZ9PZbKEanqFRarmx
         IARP0XCxakkGheMoGqlUq+XXpzgkpbQVAS+EaoHoj2A5Y0yMlxiaqBIHLZN9J4aBJinZ
         a2nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321288; x=1798926088;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6RGJXeuBTy34FbY/4es4GLetQLzSOWRUFYDPJ15LY58=;
        b=d8M3J+pqahSMXe73xYqdsJAMIW6esQdbV0M/6hwx2Xd5JobiQBb7ktFmLGu0a+9kuk
         h4CgUUjzN3rdziPrVmXH6PlDPUdR6rjykpMkWkuWj0hEgxbiUzFVmPRnuyFdXQEY4Cl/
         P9SpRJUqp1E93nNi/hED4rCorsjvesG/5r2bShVhRZZKEX60ZkNrhxZkQBNpOKV/c/e5
         KijNhqp9iGR46cWiy5olcKGtxUQV6rKgDNYDtTeImWRMCNGU/radA23zwC1FCD0BPg/L
         Wnbx2pkDSxzP+ZnHa6SU/PxnPQtkAxnu2OZ6OXOQP2L592kqKBiHm2YnI0bw9vKWvxFk
         Vn4g==
X-Forwarded-Encrypted: i=1; AL+hErEPRD2Jr47qHctot09PPngR3Hbs2us3fpcY8qhHb/9iGjUzKCh4wIFMj5VWacVp3Gh3zSp3Sm4DHLtZ1bfkAg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHIRRljL95pSlD9q+bypKErnEoCmfCwNSRVCehVz6GSvjBSLSRI
	O/LbY5wUk/07Q/jHaCXckb9YdaZ7oUpDhtvjDwBC2eHzq9u6AuYy8eyo
X-Gm-Gg: AZFdTZflEdNqCpf4Nh7ejLWoLpoutmUCoiAG13a4ZhMDLOiYB2MKwxS8U1n/IzwhiWu
	1twgqf1cCSPUMN7OpBtpz12+47CyBh0Zxz1gJz8WrpFLYUeRzKT21YzmpsCXAbjxksQrtwdwDqg
	C1BlqJlEG+U+V0fvU14Wtun7TB9mWE522lNBkXEJh2K4MQ6Z1Il9orq/rogamBS8fbpRfpsnThM
	nbEFek0yFGTqB1P1X+QBWauN53PDNt5G3tSjjzAcBs3Kz5woIdQcl1fSYpjDUPRv6JlAc3SXyEB
	dfLErTN7div/TJVzJlIj0DQsjXDffAVZq0bh89QIyVbOCOr3qpq+6hUQCXxX6kpY+4frl2nldEh
	9MiPlkVzjU2ePh1SyxZ2nKKrBFXkLSr0CSreVycM/lAaoRYRQMNS0n93JhALqYqrAPrnuXRwA5b
	Cj/4J4rdpqYYYsje1ejnPeGSbzrIttH/kOYQ4lKU/dSSRcoBeulmLv8qd65odJAZJmvpUAXK+N5
	0lnMoRTpv1e0jn2GQPm5WrR6EXoR+F0YHAVWYpzGdj04MHS55NnW6t18bZ9XtbhAQHogscLHNsS
	kv+HSSwmPgY5f7qQxFisuwbY0v6jiT11Ci8Qr1oA/XDCDlRZwYWS8S6nTum1nbcjpSWEw25NpTi
	nyecY0Tz24sPF/ZOzSdPBGf9i6qYXXwpofgc=
X-Received: by 2002:a05:701a:6954:20b0:1c4:eeca:e052 with SMTP id a92af1059eb24-1c9b76f9530mr14898589c88.8.1798321287875;
        Sat, 26 Dec 2026 13:41:27 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm72724891c88.0.2026.12.26.13.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:41:27 -0800 (PST)
Date: Sat, 26 Dec 2026 13:41:27 -0800
Message-ID: <4751d3bfda711bf1ec2727368e5469f3@gmail.com>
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
Subject: Re: [PATCH 3/3] Input: mtk-pmic-keys - Add MT6363
In-Reply-To: <20261213-aries-keys-v1-3-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-3-1ba26a95e838@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_134128_933541_2271A23C 
X-CRM114-Status: GOOD (  21.89  )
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

On Sun, Dec 13, 2026 at 02:04:21PM +0530, Venkat Yadlapati wrote:
> Add the keys of the MT6363 SPMI PMIC. Its parent is a plain regmap
> device rather than an MT6397 MFD. The long press reset is configured by
> the bootloader and left alone.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
> index 401e7143185e..a2541851cb19 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -56,6 +56,7 @@ struct mtk_pmic_regs {
>  	u32 pmic_rst_reg;
>  	u32 rst_lprst_mask; /* Long-press reset timeout bitmask */
>  	bool key_release_irq;
> +	bool parent_regmap; /* the parent is a plain regmap device, not an MT6397 MFD */
>  };
...
> @@ -134,6 +135,23 @@ static const struct mtk_pmic_regs mt6359_regs = {
>  	.key_release_irq = true,
>  };
>  
> +/*
> + * MT6363 (SPMI): long-press reset is configured by the bootloader in
> + * STRUP_CON11/12 and left alone (pmic_rst_reg = 0).
> + */
> +#define MT6363_TOPSTATUS		0x1e
> +
> +static const struct mtk_pmic_regs mt6363_regs = {
> +	.keys_regs[MTK_PMIC_PWRKEY_INDEX] =
> +		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
> +				   0x2, 0, 0, 0),
> +	.keys_regs[MTK_PMIC_HOMEKEY_INDEX] =
> +		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
> +				   0x8, 0, 0, 0),
> +	.key_release_irq = true,
> +	.parent_regmap = true,
> +};

Leaving intsel_reg and intsel_mask as 0 still causes
mtk_pmic_key_setup() to call regmap_update_bits() on register 0x0, and
_regmap_update_bits() reads the register even when mask is 0. Guard that
call with "if (info->regs->intsel_mask)".

Move MT6363_TOPSTATUS to the top of the file, or pull it from the
MT6363 registers header once the MFD series lands.

...
> @@ -348,8 +372,13 @@ static int mtk_pmic_keys_probe(struct platform_device *pdev)
>  		return -ENOMEM;
>  
>  	keys->dev = &pdev->dev;
> -	keys->regmap = pmic_chip->regmap;
>  	mtk_pmic_regs = of_id->data;
> +	if (mtk_pmic_regs->parent_regmap)
> +		keys->regmap = dev_get_regmap(pdev->dev.parent, NULL);
> +	else
> +		keys->regmap = pmic_chip->regmap;
> +	if (!keys->regmap)
> +		return -ENODEV;

We do not need parent_regmap or struct mt6397_chip at all here.
mt6397_probe() gets its regmap from its own parent, so trying
dev_get_regmap() on pdev->dev.parent and falling back to
pdev->dev.parent->parent works for both SPMI and PMIC wrapper devices
and lets us drop linux/mfd/mt6397/core.h too.

Kconfig dependencies need to be updated to allow selecting this driver
on SPMI-only systems.

mtk_pmic_key_setup() hardcodes IRQF_ONESHOT | IRQF_TRIGGER_HIGH,
overriding DT trigger flags on MT6363. Existing irqchips do not
implement irq_set_type(), so pass just IRQF_ONESHOT.

Please respin once Angelo's SPMI MFD v13 lands or settles on the IRQ
handling.

Thanks.

-- 
Dmitry

