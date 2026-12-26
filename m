Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E81606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 23:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B1a6NCjv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybje83VF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=; b=B1a6NCjv3tkEX+OA1jHiDmpFrY
	EJyGBzVEF6FEFxohuGqOksHVk03/37HhbHE/2SXwm23XgVkNQ2ikmFex8hhNbEA6WVsbtpEYb6ORo
	fODV2NqvCPBlKMvZddzLI/F+l+22HZXnMcPkUWIWNkO2oa3O5UCH6sRbW+At0lTSt7CXAFjwR1vmt
	cNWjV7iYSSKeWO5s4KjLFTkmzvZVHj3fwzxThtoQEIJKl0IBCpQX1aP/PocCzPKTOIyikDGHMlX5s
	eY2HSQ4JCM71mrmTt72VOFdcczYlxhdthwnx50F8574jdJa1TvbnX5BKyjfYpxgOz3HOHXczCC0uO
	8uFaFfhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhao1-00000000IDD-0zc3;
	Sat, 26 Dec 2026 23:04:05 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhanz-00000000ICU-0bIt
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 23:04:04 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38ab8092b33so6712038eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 26 Dec 2026 15:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326242; x=1798931042; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
        b=ybje83VF42ZmkidUJawyxAEI87ohnhVM91DIqlAU5WLd4Ya+0ui9z6/9ZCflhsK3ij
         qsrqWKJkt9IbfhozYRBi6lhbzOjL+Y4hLqsuY2BArtelyR+MeOoc0vJYAz7Jsf9mkR+y
         koGYR9/CyHL1D1xZoaCGqtx8/i3xDFZklzNdCqUUHr8BEqB+Kc09WU39BnDHZgSGT5L2
         NcgX6RUZihc0eejpUPodbqoipNx/nCK0gYWQM8JdrLoeDwBEXusOGr/89gMaQL8gikff
         062J+lVjQd+UBgMNjzgMPGc6C/8FP1yp55+5ry+vQHLgiVXKgeo9sQg7DsIwnOGY+Dxa
         t6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326242; x=1798931042;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vaTPuT/v5P45zoHdF30pO/NOPcNamdnndcMIFTsyM/4=;
        b=W+B0eRXWqlEfvJDTTfvlxDM2bcj7J7t+A334ROwsSADya+qYxU9G+zUuztPnULNPas
         nOKoOCl1GH0ZI0+cKXQHVlShRJLVhGgsbG4pj9fjnuMIqMsuVn0TeAL3s1o3hRGLC1JX
         8aAWYQIfnbMDpDIh35UOD5IKd7SqvxstSS8fyu7+Hn6xu+wQAYQFqwz9CdKOF5ssH/HF
         weTdQ+icQPcL8lOUmf2fgfHJbKIE26oU2b6BFsaAeLCKaodQbhgbNdZnNeXPgpo/ob2r
         oqin99RO4YCjeedsuxLh9K9nxLw0F9CMFc8zYXUh4gCmGGtDZFQ4f9ONcRUtNBnxjAl7
         azqA==
X-Forwarded-Encrypted: i=1; AL+hErFdSrVu0eufT1Kx1TfHfFdGNeRWp+GR9ukFRM61dRDMreC03Hq1wT9bjZZ6qHOfMrZ106a2Yymft+pabkYj3g==@lists.infradead.org
X-Gm-Message-State: AB4q+uG+bpN7zZrUBrogVAMPtH+YZ67NLvcRc4zFQcG27cmb1b1pmiLL
	scafs/12PU2kotw6ytHRNfMvfqnbh3lJGY8NUw6LST0dSmE32MXLVuS6Yzn10w==
X-Gm-Gg: AZFdTZcuqs6zoxBac+JMUdmMGuQtIUZDWTP0MnM/TsfqNApETv6e5QyCmGZEZboOg+D
	kyIz0/QSby8U+Rg4q6RkfqRoGUtXfuJACINrdAVUPot2egDAYoRRt1jigbQb6f1Y7JvuG8B50uV
	yORe99JFgkylVIJlRVYYzH8XQOSTCUDjQvpYGKvw53rbOhLvb5Ey2TDukhR37M+t/mzZT9CSBBY
	5uGumc/k3rbesqcpMiIncM299Ige0CLWD3fk8AsILcpGNB6YITfXSfRyHnDBh9rSODaSG4rGRiQ
	ZlV4VrsPl4WCax9OXdk5108XixXUxhPKGDWV69bNj6q3sZLVN8kepWcPqdDW8vgONvSmD8HhYL7
	V+Wb4L6iVHvYhoTT52QbDagKpoiy1N3GOFj5i90cZZhjFSvOqzdW5cHCAF/fXPyhbhJRRVyd+JK
	DoDY/jvdRnaxjbDITYBZCzJw8LJJsr0W42oBdP/cpkiKQVEM2eA9aMfoPJ0tF1eAh7GSSQCeEAC
	nAKH8zYYT15bczBgsbmmZj1QcU+oqkHtcspcIKSWwMX1wV+gdcwwnCicN9AnRprL6nAWevxWTiF
	iYQ7PIqmjJuSwzf35m4rPS8YIc86qbcnrykQpFmEtXxaeZdS5aRMdy9Htj4LNx7g5qs0irzbo/3
	INWaeBzM+S5y0Nl4=
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr21436057eec.12.1798326242042;
        Sat, 26 Dec 2026 15:04:02 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm37656473eec.28.2026.12.26.15.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:04:01 -0800 (PST)
Date: Sat, 26 Dec 2026 15:03:58 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: iasnezhkov@gmail.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	linux-input@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Input: mtk-pmic-keys - fix TOP_RST_MISC layout on
 MT6357/MT6358
Message-ID: <azBHx9rgWDGZQsYu@google.com>
References: <20261126000706.15649-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126000706.15649-1-iasnezhkov@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_150403_180096_EA74EA67 
X-CRM114-Status: GOOD (  15.68  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 12:07:06AM +0000, Ilia Snezhkov via B4 Relay wrote:
> The long-press reset setup of mtk-pmic-keys programs TOP_RST_MISC of
> MT6357 and MT6358/MT6366 with the MT6397 bit layout. On these PMICs the
> reset enable is bit 9, the home key mode bit 8 and the time bits 13:12,
> while bits 0, 1 and 5 hold the PMIC watchdog reset setup done by the
> boot firmware. MT6357 additionally passes the array index
> MTK_PMIC_HOMEKEY_INDEX as its home key mask.
> 
> Patch 1 fixes MT6358 (also used by MT6366), with a register read from an
> MT6366 board as evidence. Patch 2 fixes MT6357 from public sources only.
> 
> Sources (all public):
>  - coreboot: src/soc/mediatek/mt8183/mt6358.c, src/soc/mediatek/mt8186/mt6366.c
>    and src/soc/mediatek/common/mt6359p.c, pmic_wdt_set()
>  - MediaTek LK2 as published by Gigaset (github.com/Gigaset-dev/lk2):
>    platform/mediatek/common/pmic/mt6358/mt6358_psc.c
>  - MediaTek's downstream drivers/input/keyboard/mtk-pmic-keys.c as
>    published in vendor GPL releases (e.g. OnePlusOSS
>    android_kernel_oneplus_mt6789, MotorolaMobilityLLC
>    kernel-kernel_device_modules-6.6)
> 
> Not addressed here: MT6359. MediaTek's downstream driver uses the same
> layout for it, but MediaTek's MT6359P header and coreboot place
> TOP_RST_MISC at 0x14a with 0x14c being its _SET alias, while
> include/linux/mfd/mt6359/registers.h has 0x14c. Someone with MT6359
> hardware should check mt6359_regs separately.
> 
> Found and drafted with an AI coding assistant by comparing the driver
> against the sources above. Not compile-tested in this form
> (both patches only change constants); not run on MT6357 or MT6358
> hardware with the mainline driver.
> 
> Ilia Snezhkov (2):
>   Input: mtk-pmic-keys - fix MT6358 long-press reset bits
>   Input: mtk-pmic-keys - fix MT6357 long-press reset bits

Applied the lot, thank you.

-- 
Dmitry

