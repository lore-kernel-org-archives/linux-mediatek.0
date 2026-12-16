Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B41606A684
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 16:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yLDV4J2K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CewfMICv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=; b=yLDV4J2Ke6sTYV
	62V6HjoJh2kWkMLz4YVl7n3EM7FgpfaoWNCfU9rXdJg0Xd0hotk/gssWTIPiihQwix6UFKx0LXaQZ
	WtEchsCRfr39do0iTYrw530VjJ+RPoA9jqGTOQwy3Nuipp1ChOzuWvdgMm4k4TfbkLWrd2EpCFvlJ
	SMf+gKdnUIxl8iGXi+IQcYCsRXZAVbzYnlmqOm7cKqpP9dcbJpIDwwRp0O5dEsaACRP8y2f47X9kG
	F6rFmGwuJOGmsa8CCDlSBHXPJI27RNoG2uTC+Ya8nVXCcrkFSQBug4uD7p0GIo2nlkj4KmylKGjoK
	onXpmulfXnLF1UbbqqvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds0o-0000000ERju-1TEI;
	Wed, 16 Dec 2026 16:37:54 +0000
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds0l-0000000ERiO-2TrE
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 16:37:52 +0000
Received: by mail-qt1-x82a.google.com with SMTP id d75a77b69052e-56031b4d70eso17579121cf.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 08:37:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439070; cv=none;
        d=google.com; s=arc-20260327;
        b=GicdFjfq7wG3RZVuaPWBx2KsxgLE7iLBemXnTDIJAWo2K55T9eYhnOTkPxFwxlWbCs
         2rTSgRT1fN53dB3b2yQ+zYOSU3qZvtyok3FYC26Ytg4kfXT9Qd4KG/ZYvfjQWWiwctqg
         bvNQRjl+hCDYQITieRvXksM05v4gFREaN47n5gAeY7t4IJSZnCeFCBKzuHvCd5Voeq98
         AcWjW73KzmHCOdqkht6GHowTnqS1P4VeKDus8jaYYzLAY4NUxT7ZpCRGMwrcnuFwBOmI
         g81j+HcyZ6MlS3m1lqk7d0tzlgUo9DTch1HWfSpXAfJ0sTc/Tz1YjKT5QVUcgoA3i6Y3
         m4Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        fh=f/pwwxtVf1UBNCmCDxp48UuDHah46Qkw7dGjft+xhGY=;
        b=hlgTVwrXzgZwgTlNr81sJ3/+w+cnu0zhINzYukzu6krgcPIFEmyb3vmox3DzDQ+Vst
         EilqBzFAXYyI7PP6t56wgB0oX45M4lBj3MEkDyelTozfWiKAtcMbRBo3zIK6BAk01J7T
         xaNHkdt3qGsek8wybtpeFgMyQiYNFQQOrfbxwLjiAE6ZNIXdO8IlPULf9zjyqSvv6cZO
         dwQpQLtNL8VDZzcanzCVgnSWPrtM6u3kjJ/HqI5BlzZ3O33nUUxL1C1ZDB324xR377CD
         79K1eXTb9IzoMHt1ZOxhCwf7LsgDG/r4OwT45VzhLDPgvCj7EXDPaWfPZgXJRNg3H7EJ
         7D/A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439070; x=1798043870; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=CewfMICvDjLGKx0VzJ/Fs2CqFtvFR/EFOSsnmF1AZSglPK1CVM9+gKpS+5PX7VknDh
         dlzCmiVKCMJGIol+mo9FGwoOOHuPFxqzxkp9AFFdClWxpMdI32n7LSBioSRhwE263QSQ
         qglB3t64+N13OJCZSDKi2on1+/Q3/gqiC+ZHPiutoowrZOxmxTX6sQZymZqTLGH4Rp+O
         KW7a/7l/rs9XEXNon8KEkUaFtRPFSGNZRQM1ZiRG9NQFQBaxRwex3Gr7AO14akhF4Hbx
         qT+L+LgOOeq64XkoCIhyO8CMB4tCDnoJ82Y7iJ/ljCe1pur9aiYeCSjWgsmVhXWQG0sH
         nVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439070; x=1798043870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=Yu8OOp7gqGwZAc6qicPP5csTIWheX8XsrVcV7AuvPFp0bXqfmfkZQonwTi+yFcCn/S
         NFAF2risvuGR6bxyv4B2G/QZi/CKdSkXTQTm9o6dmPr+mUhM/70YuIMlDMapzCqjKqN8
         5eKx9uB5v3EfP79YVuosy8htHQRFBP04PDzZxFNdj9DIGzD/tmw1ZAnFd4f7k3oDtxWh
         Rbx7ByiKfKgSUH1ighlkIvRSXMj/2VyHswTxjfXf4fDoK35TsJFR5/sxVopSSY8Lew+h
         CrguMSQBnzDdCIpghETsG1BAa4Ez40nVaYDR7fE1UXeBj/N5iLNQsNM5/9B5dLmVny5q
         xpag==
X-Forwarded-Encrypted: i=1; AL+hErHkKLxVA4GtAmeBQyG9zgioGK68GLO/XCFEK7gf/qNuh9TfNXQeTEFW7dUMrcrxRJdMPQtPuCVP+GXHpIitvQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGhaduiQg/IvO0Aypvj33DmXO4vZeBC78S8uSGFU5dOKARzJE+9
	QOK21+/MF/XfVuwMCyFcbSrMKyFgwmQC7nwxju0niHLKnHSjBgg7doYao2jv9Rq5GIm4OSKLd45
	HR8XiA1LjoYhoK8CPX0JdvNRZYOScdzg=
X-Gm-Gg: AZFdTZcZFfE9qsqviscKagLud33zFErALVXhmMNuTYkQ6RqGHTi3Ws4d5CrFGCZPsKn
	CU8WkiiV2KjSN97BKgpyTfhg5SA3YDkBqMSvMGjH0kL+acD9jl/ZztLDs3HKHTjKpbmtbNLSyPK
	mpdTOy6XX1+9sMQmBQ5yBZUYfcYApTJJW/2eOu+zry0KvJOzXvgu/6t0Yk0ahoTLsqtSYsPGqVS
	pQo3lLMbSJD028K1FUfPfkRMy27nm+0n/iiISp4pnBJcGQkLppBVYjnfgB1X5UGjqGi6f+D+P+2
	jxvZdQ8WYlxy5l3glz7P9wHqfzDfxsh8glBRYWo11JOM+5w9ShjD1QaTQCnubShXu3EURaQIvPn
	q36eKGsw9PNZ2oQuX4DfQrbO64RYMwZ32lPY9HOv7N+InnWU7Wu7LDa9xD1HM9JbX7bLhOzA9WL
	4=
X-Received: by 2002:a05:622a:1790:b0:536:24e4:d8ab with SMTP id
 d75a77b69052e-5603ff78c2cmr43660981cf.55.1797439070058; Wed, 16 Dec 2026
 08:37:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com> <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 01:37:39 +0900
X-Gm-Features: Aa3M54oqCCX9ZDMnN48oGLN68iGc_UrtfykpGodCSevoWBvmFaQgs_0XPxIBUPI
Message-ID: <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
Subject: Re: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083751_641873_5F54AFA3 
X-CRM114-Status: GOOD (  19.83  )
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

On Thu, Dec 17, 2026 at 1:04=E2=80=AFAM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>
> Add a machine driver for MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output, which expect four 32 bit slots at
> 48 kHz, and analog microphones on an MT6338 codec.
>
> The capture links are only added when the board describes the ADDA_IN_BE
> link.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  sound/soc/mediatek/Kconfig               |  11 ++
>  sound/soc/mediatek/mt8192/Makefile       |   1 +
>  sound/soc/mediatek/mt8192/mt6983-sound.c | 227 +++++++++++++++++++++++++=
++++++
>  3 files changed, 239 insertions(+)
>
> diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
> index b294f8548737..fb581aff669c 100644
> --- a/sound/soc/mediatek/Kconfig
> +++ b/sound/soc/mediatek/Kconfig

> +config SND_SOC_MT6983_SOUND
> +       tristate "ASoC Audio driver for MT6983 boards with TDM speaker am=
plifiers"
> +       depends on SND_SOC_MT8192 && I2C
> +       select SND_SOC_MT6338
> +       select SND_SOC_TFA9865
> +       help
> +         This adds the ASoC machine driver for MediaTek MT6983 boards
> +         with speaker amplifiers on the enhanced TDM output.
> +         Select Y if you have such device.
> +         If unsure select "N".
> +

Does the MT6983 sound hardware itself really depend on the MT6338 and TFA98=
xx?
These are external, board-specific components, and I don't think the
MT6983 audio hardware block or driver inherently depends on either of them.
I think the patches for each driver should be sent as separate series,
and the MT6983 driver should not select SND_SOC_MT6338 and SND_SOC_TFA9865.

Best regard,
Akari

