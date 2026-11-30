Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AB6606A320
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 12:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LQxHxml6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=E5Nto/zg;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J1V63MvQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=; b=LQxHxml6wXk5SMslRPYScKZsjK
	sifGZJMo+mn6mOECX1hDxJIzZbRcx9AOHHA1jTeC+ceArFR74CWWJsAx76fgGSN69N/xQeMOYR8Fo
	dGmPERxVokJKyk1Hy2Bn9mUOih0teCbFunq0NPReaT2HIVuM2Aq71FaFZYI2Hi5d0FKUJpn6rMYNx
	ykBqkebAgvqeKHgeGQvhclJnowmHAQFp6TtJYutJjCagE1TjfuH3WsoLAFwJN6sslJDhs27zHEQ2O
	3P+3gjwnKqvbw1upKgdQkSvU640pzMxn61v4eJMsdfQIhywHArsHNhPjkE/eZxa9my4/5CDQATBSJ
	43NOBGMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0xU-00000004aZq-0lUL;
	Mon, 30 Nov 2026 12:58:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0x3-00000004aKl-0RuB
	for linux-mediatek@bombadil.infradead.org;
	Mon, 30 Nov 2026 12:57:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:In-Reply-To:References:MIME-Version:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=; b=E5Nto/zga/mCb+YaVYAsHs38T3
	rHHRY9zjLRAG7dSruyxBOTnBHIbfe4hyKGfkqD3r55UZrHV+4kWTIkgHsK4q9cM9ctBbk02GCsRst
	QGcu3K/58klXJYpmm2ul7TXEPlWUbpXYfTbmHdWzUiuLTyCgs1E2WLlJwoWEMOv1VmIvwShpZmb22
	PYEVXyGNjf4ixHAMDHX3G61r765nWEBue0oLvW1rZjrBCSMsAzO1mfMzVGCx2CVTjtDaCpf8XEAs+
	u9al0kHeBsqTKa0UiijwuCh2fI5ZqKnb0WZzC9IQHQ7nuOfeBEBCcNgx0dvqKpHQGPeIJna+6MIcQ
	8+S5kBvw==;
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0wy-00000009ti2-3F5w
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 12:57:47 +0000
Received: by mail-qv1-xf2b.google.com with SMTP id 6a1803df08f44-9213f004a14so137097906d6.3
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 04:57:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=spF/rFKe+gPc/BFxykPPosfDSxEUCPs1ejlcM+fsPhibQlnxoDOyKpnhvap+spIFvu
         0FoUy7ioAzS06+dX2Rb8mIBaodzI74CIDa+qktCOIBL5dEVFAI/SnqfQjJbUqWsgpdMt
         V1T9bkoD1KW4oRjxTyAmfjBqx9pMr+M73+yjWv90jqPtyPFc3dgYe8LSk358KJsTmU5l
         hsTMsYXI8Xi3UqgG5xrhDU+FCXzVD/TGnctUaFsGP7lMS0vevRKq3IDAV8alZCQhTZq4
         xuLQ6v5THdxcXahZsSeRs6saONCpp8UHS5ZFr711YMThieCmrfeD+u6+b4oC6JRj7pOe
         l/Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=lcL+R8qAMFm+/poEwnQMbVwA15WGySJynmWhXqjxAI8=;
        b=eoKHpSlJuupEiQeLMym11w5YudhqMsJ1TPxGA8nrZf+04IHkPzmDrGvO1McQAWPrSx
         3p4TfnERAiuxqbSp+WceM770EwxEKSf9zOJ9XH2rbPhQ2k40FdYj39b8j7C7xXOzC9gF
         QD3ZRamocbcQ2Lb4uLVm/ujqLi13r9DKTgINnJqc2jah1htPv402ugyvwJDfsAX3lZZX
         60fse1yg9ANGDC6VN1Xfn+vHmnqFFYB0QDfmJGFMRS6x08rbu+2nPEYxYguFtCLR2j85
         60RlF+e1G7O7b5KfLrcMmjee8jzWwi9oqt0cM2m2S4bo7HTn2nkdHa1qQHoFXsEo8qhY
         D0Dw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=J1V63MvQp69cf3ZCBu9y3F2nz6/9O6CAjsTo2JjP+Fm41GjmC7Ux8KggT7HGzuD3CY
         ZNdfb54xdUkQmYN/wiYNs0RtFxjp046VlW1fxS45Kt2MKTKnttypA4+6MkLVknfrD//Q
         9xMqf0+ehXMv+JgDtrv1fyVABG9ClqcRLKEffVtK/COn98JDJpGSiRHv3oGG8zI7TRcf
         TWXpnGnzbBA/UXfNSPaa27o42CX8nAB6WLVys3x4IGZb3QBLDFk6YjixboZOs0cH5TwX
         VdtzKfdO3DFLLDN+bgbGYSV0ZSNbWKN7Rfh9tBN3eUU12aKQ7rw0hOd/3IPteJEAelpT
         MJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=ILdUWeLR6pxqwwFnD6/Lk7AlfQSVTgfjDOYX5OAqL6b3YIPaRUMn3Mc2ZEQwBBuef7
         L8Z6J9lL07CDOy18QF5JTnGjyWkqDP7keaQ5QVRWkTTpBsoWsW7G7yqZgrxHE+hbdn/D
         doXghX61ACcm+RaV0C0ie0wPHCQeFj2L3hOgFABLAPGVHWSvUE4UOCWm/je01pTpa2fJ
         DAMQY61TmYFFPd8MrxC8Eh8FDBLciorAnnIQSQweczgFY+VV6iYmPb3qJQfZNyvuiSYB
         4fye7EnmByzKgqu16CjB4K74fHxWEBNU0Xs/bYlG90zT5vBUFi0UcmrhkhXwxi3I/+my
         sl0w==
X-Forwarded-Encrypted: i=1; AL+hErH/rDX82JcblZdmKCFdUE4TxzJ7U7wPNNNf47YBAh7btQ33ERoG1agm7tGmYuLL4tiCAlT7V3HxSpR+7veiUA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+P9OXBCnikPsMez0m01Ue3oCtbkm5IF+IDQhOzF3U2RzhmB2s/
	k63Ju9EUcHO1Zl/V3P2lGQtb74Vkkxm2YBDfXJnJoqLO8iRqCSKA2ZxvxH8mlBYyiPO6O0RHrRn
	3tNGoU7bgsB/x6OIDf3uf56kuC+VdzvoZBkiEandojw==
X-Gm-Gg: AZFdTZdMo95DCIgshVqWRrbL5snXk/QOXdjcqxwEoZoMggRgCuu42tZI8rm1hHQQelI
	r/I8xndr2Suyyy8dPkRM/vcKVaiySgTOa6ZDcaF3rwFF1TnqTqE7aHn1/FP+U5H0Uo6s/6p/YSv
	JRwMuNvrR9Ls22ry7EnWJjIGSH6fXvtaw5ef9WRf39NPGAnYCkFoqXY4vOaRtPsSWoJIRCLZZGZ
	lGfdQc2HlkJfiksWfZqFpm46clGTEqOjsTJiGCCfdSltO/xRmWbthBFSmTCRL/hnDBTlxCSyIb1
	xxsyncjFPvLVSI0iCcWKpHmp7V5HDAKEtYBu2fGIcotGfenFOddsuyIhQwsP/euw3jD76Awve5h
	Nj+ViqnLif7Dyx/bB+bTGZh/Q70ObZptIcPimH9vPiEpQtpN9B4PA98XXATMQVtg0UtedYJ2v4i
	MFzQJzTZ5G6F0FGHTWrjaXHnBCiU1hKEA=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_125744_859717_4174E3CA 
X-CRM114-Status: GOOD (  13.08  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.

