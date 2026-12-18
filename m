Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7A6606A68F
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 06:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lYbXcsOi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXIVptVI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=; b=lYbXcsOiWQsr5fcuAcqh2h9pix
	wRaZuU4OXQiCcgnEP1LJQJTtYJXECKa9TQZzeWvRsB6ymJippGXKRk5ma/S5UFCB7RZD4oA1N1S3L
	sADcC0aLjXyXYaPLiDxHsJWfHthiezQeQXpdzQwhRbvJlmlCGqQfTb9rG2/crbiNFj7LwgziZXwV2
	qdedJGFNIblD9YrWJjt911K0yJpKdYAYLu5DDpRVhW1My69ug5wx8q1JpPIC6P9HqwgmZO66jp4oo
	zz37BmNac5OQqT8tEiEH9wMJedYLrYNBRbbcQHQkLzfBC5oIrYYsNxDz7RzsWJb4MOs0/f5XyVNLm
	dM1wZQKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRuL-00000001Osj-3Kdr;
	Fri, 18 Dec 2026 06:57:37 +0000
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRt6-00000001Ojy-2sRr
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 06:56:27 +0000
Received: by mail-qt1-x82b.google.com with SMTP id d75a77b69052e-5365d26ccbdso19170271cf.0
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 22:56:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576979; cv=none;
        d=google.com; s=arc-20260327;
        b=OEmbK4M08ZnLDOqMGTETqnelEYyx3EJHVuq8vBpickChyfcP85MUB4+/S+wW9pNQJF
         nZM3QiLlD/UcHNILkGQWl/Cf+7AUWBFrv57gN0m4/ZJmg2r46ZjTOqfLL3GZQJCgr8Wt
         df5xj3b6A+kw0Cvbvt375LwFw1y5/zrPGtDRt5EmcKVAQMypbRqHoI9+v6ndkEmWiU4C
         jrCigsDkQ2gJpuRy/dRhipysjepx3KiNh/PrMpqkMUl07B/dyeWHSJiZR262vnbVY220
         Bg5lyqUOtAHIULvR1jWzcyY6ZwY7bN0zIuBttr57vT0cUScnYn5kCWPCWJHIZZR5Qt29
         BlbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        fh=w0GGWgsfnHwnRuJOdLuP81ccy9FKYYS2xhJ6rY4nzo0=;
        b=gLn9A7pauNlVF78n+qOAjXEtMqQCoVU5RoC6oTx2CcCpPyZm9vcA/2DFHGhK9WM3Pl
         RM3XoUZTaQEH7UUvAJtKqHzTq9rqf2ruGH9eAEQD6ZCEkeK26Ny2ZY8p6kfM9yP+kdQh
         E59L5PK24IWSqWYjNfr1P2Tv6frX9YNvSFKBEkPRROCVK6Jls5zHWiBCGpXwx8MiA27R
         RaQ8iCxdALJwMh9bgwi5hSobwlGKpxQj2PVm8e7ZUpGiSRzTJYsQnfr18sZ4bHkLj/JJ
         D8cYiKHL1X8N/BVNheWQicc79GayuKukuLHrlIlca/kZnmcAvZ+e7hI0cCKoDJ+zlJkC
         JxEg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576979; x=1798181779; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        b=YXIVptVIMtDKJMNzSYyXCkHwWVckJu2XmUZWtTC5s/zt7+rRQtMwamBU0KCq2A3LOR
         rvumlBZgD727gxJ/2oPsLMgapsRCfj+xE9rfyOng2aSyXyUufPKzF9/zHYpxVI4TKw/+
         L9wrMRx/mXQI2RvevTRp51+mEmuwiQvGypzeESWpNJy1U2YIjayGZjnoLLGQQ33x2+T4
         vS01HMTtZdafyfATfqiHxkw1JdswtzSOVlJEMgBr5BMadbnTtfgnhy+CPdPetMGaN4aY
         1kcBRvCcKGGvvRN6OvrBUWZ9A0fgVAlz/5KYZd4yoUSMrUTh5UJh/Ej4Jhgpzn/b83QK
         dwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576979; x=1798181779;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        b=SW3lEnerdOQjyHapYGDckbtcjgnn+nqQx8qB/5/qocm+oISK0q1Ly9bbzyHa6aVG02
         g7d5Ts957yUIpKcRmILEI8PPrvtm/+87AXmXUpHQKfjVheqRCibIXagLLsJyvx4fbVWN
         OthbY9spdkPozULb//eyxxVLYH9M62vGF4teQnLa6ith4399pafkGLVhi+s+LpZOC6Lu
         iSwvlXDXid2VFO9o3UoAFCqSN1LZOnQIPBP0NeDyTm2iOFgjkWP13M5ukSNafQTwo3Qs
         L1nmA93Ze3FTvNnCJpG/rk3oAaBfieJT9ifI9AqtkAKVD5LIx2Ukw6NxwRnC8sIu1xnc
         tszg==
X-Forwarded-Encrypted: i=1; AL+hErEyoEFZmoubVBDLrVY2XWduekxnm/jEvLkLJjLXAoRmDzSIKGECcw7SNPJPrp+/TIu3RUSe0RkRBWWLRn1wpA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGum/ceyE+N+aJOuhx529GgJQJRQUh74BDUbXiWUs/7RZlGPDw5
	87foqsb8KQlwUHDF2zgHc9ES6TvcVDTNpdjQCLlYqmjYIS0ghN+6FgDu8p/ohQCvl4Q3n8EWY8E
	1k237WfpNYfVNpQ/wPPRAy/2iXSt2crY=
X-Gm-Gg: AZFdTZcRQsL3dWWkTFoCTkPitOWZYly8bzQzK/a1yCEopJvigJi4tOm1lcoXGYR1qgI
	E+GrJAEkjxvQDGz/7+zveAKEMu6MCrmJmjrYttFjKOMCiNkDsySF4vzLhPIUyEItAIEX2Uz621V
	sVHMvOErIG9/iwb9vfuSSi3KrMxLHb4KnSjMfYuilFynkYrtM8wnM3gq34auApAk+dzKZG5dzPa
	TCUPOTwbV7/eLrVRxBO+9DzdORw8/1lGqc/L/0mireGZR5HLbQMafjQU4DzepL6v5O3AGB7KdJ5
	1YFqxdFSbkT1aau+jrQ+FGzw7tSXrgvO1Az3gD6d1VxtPsvZVx46apbLHHj1V9VkvWd6nCBmP5V
	ewnJUv+ZOcyoV2f8FwowO/iDVmxQX/Y506YBs1ijL8tF8XvdApkdhBMvKE+Y3HDkYDVd1M0/bg4
	mFVGb10yyu6Bz0Q2Jbx9GQn6DP4oWDMojRqvsWrCpQg8qs61Z3EbeGGOctVPBF8X+ZrsPs/lid
X-Received: by 2002:ac8:598b:0:b0:560:4178:1bbb with SMTP id
 d75a77b69052e-56050a5162amr80158771cf.51.1797576979382; Thu, 17 Dec 2026
 22:56:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-mt7623-sort-pull-tables-v1-1-258a58ff6816@gmail.com>
In-Reply-To: <20261218-mt7623-sort-pull-tables-v1-1-258a58ff6816@gmail.com>
From: =?UTF-8?B?44Gt44KA?= <nemu1.2500.o.o@gmail.com>
Date: Fri, 18 Dec 2026 15:56:08 +0900
X-Gm-Features: Aa3M54pTJ02w9SlrPPaRbAgT368IEX2Fw6SMbltvlOwz0ta7J0waBq1IIoS6adA
Message-ID: <CAPYgxok6APzxfzh7k0cV7g7i_TgrBLE42XxeXJ+L1x2ZnziJrA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1 tables
To: nemu1.2500.o.o@gmail.com
Cc: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225626_370475_7E35F838 
X-CRM114-Status: UNSURE (   6.02  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please ignore this patch, it is wrong. Sashiko pointed out that
sorting the tables makes the wrong entries of pins 108 to 110
reachable, so pin 110 would then write to 0xc60 instead of 0xd60.

v2 fixes these entries first and then sorts the tables. It also fixes
the same entries in the MT2701 driver:
https://patch.msgid.link/20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com

Sorry for the noise.

