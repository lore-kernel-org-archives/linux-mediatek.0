Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B65606A32C
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 14:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pcVlharw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSSVKw2l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=; b=pcVlharwBvSyjA
	MUa8kHKf/3OVaIAd4Prswlx9dNt8OfQgDbG1w6gSS0jskv4ln7vqpxeKmj1jKmi9ONk1t9HLzM4CX
	McTysaKSO8g/yZfpyGvahTJIE3ZCkGztg9XO+8urVn0qjYLvP2FzgyiAgleiuyD57JE9oqiCRsD/u
	LpzI5NQudgfBfHb9c/ru6Y2bUmjXMWSSnAO1Tf2edvrhI0rJq4U6PfXCUVZNid9vykfRGslHCkVQN
	l1snjCGB2jzvAlpQv8oyy4KeqS9D85sV7TGcZA4HyB/mkn/+tyncRnww5+fOu/T3jvaoTHb/yi88D
	SM0E0ea+VHlsT+BZGLUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7gL-0000000Eumb-2yt7;
	Thu, 03 Dec 2026 14:21:09 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7gE-0000000Euic-3ZPc
	for linux-mediatek@lists.infradead.org;
	Thu, 03 Dec 2026 14:21:05 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5b910c838so5016846c88.1
        for <linux-mediatek@lists.infradead.org>; Thu, 03 Dec 2026 06:21:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307662; cv=none;
        d=google.com; s=arc-20260327;
        b=iIDv2boEb6q6yUKodWXpfE9lxXDgFwijqI6Qj4yedinezSbvhO82wo3cf3n3rnIVXA
         +PsB+k5BOyRBNK0w1dVJ8UzliUyfxxL97jXJBXV5hNOP+3JVpl0uUuQ99wmdws9B4APH
         0qiOPLd9BOE0Izik+dNJUY9Jw6pwwKfIGBed7zGmGOmzgE8kbj4Qaw9GiBg3UHs2V9iP
         AEt/QdqcLc7QHybOrTOudq1WUsF1H2r/Faz8CFFhC+/CS8rQ8ajQS+jvwOLRvTk3p4qD
         4ginU5d1TAJoYVe2sEAvbiq7R1yV2ML3zpannsu06SW3oWZTLDNbMALv3WJgHPVlUIqo
         Ph/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        fh=XMTytg4zVFr/TdroXhuFvNazNoMc2nQFu/63cuQSKo4=;
        b=e1s7AJ2ajSXBM2vAGZMBJpmqYXvH/vQfSNn+WCsGdFIPv/ABvtfyo3jkHJgZ244nCK
         o19g+6Tn/IdIET7ZSvWreW3/ql17Djr/LP5HZDtoTQNz35/Dn6YTImlPMSAIuYxgXnch
         nJPlkhBBJ9CVER6Ln21/r0Zqw1eF78K7oAZMXB6CWGdLHQp3N1vbVjZvc44dKWRaOw8L
         2wuP5DO9/nyUggJH7BXTSsdDDd9F8Sf9R9lVwGBZNs+FBuuizM0CXx7dmAQXpzf0RKMX
         o99/fIL3DYE/eihVsy7Nvesoo/THW3rbFgAXCHdf40faoYVK+8qiATUZ4z7yW0ES1oqA
         z2Gw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307662; x=1796912462; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=hSSVKw2lzOvRcRkygehHrrn0L18QyjX4IXDbOHXQjlRyS5t7s+EXTsL6ZvD9AzIkfc
         /ucX64zJNc+9EtJJhg3VAahHvVgz2q2y6JD21hgIyOW07JU4iPX+WjmzLGDTFL5tOZ93
         658q3I95DFk6GxpSNfTvq/bCfMx81n6iMmDm+2oxexdJrbsVJedhU6WsdrzOtWcuM0Hs
         p+S4milZeYMMrqw0N3ttkVJzzM0dF8jAr8EWqZ4ukqeo5t33Cyy3om/hSeGZAzxfOQw2
         TJEpclab3tZ77OpbbJipLgX6VWLkHmKkItPP5naQSAYX9snHpBHmL+3KK1DWjNjGZR4C
         svMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307662; x=1796912462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=tnAP6S7tZC60A9lpIbQDyUbs7Rj5vloODgmB/8ywaD9c2tifTGypvQ0X5bsX4B+UDf
         XEPYCK6h7SZCqZZ7L/MZ7fsyFoV+O/3JjGsKVmjxxKXZP7slH1UF+r0q4mJWdJhFBsTq
         n4kvoz6rgecjYH0mXflF4eSnF/Go8S3IYbQC/Jsaw/TRQzGUHfI67aCpRbXSpV8L3u7q
         V4AiUEAFK2KNMqWxrvDy0RE84I9Mn/NstOpJZ52Xt0KkCEJUjLz5CX09ajNQckMEUwB2
         /Q5PBs4pf6WkApDx2Yju1fDXaxPV88Ox9pvZXmjOkaVpSr+M9mG6CZ7ocBZssrZ6x+Rs
         AvZQ==
X-Forwarded-Encrypted: i=1; AL+hErE+R2GJmaQ50vFz4t/J0qPE753yqwiLVMB8q97W0oYkFpZ0MoTRPZe0Ies0ytWlizVnikKQsLbU2KrXvna8xw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/mJGtIItC2DzWQRw/jo42PE7ILsMOnF5ilHVzJxFTm4xUZpiHx
	tupNRJ5LmYz3q1WT7KpLFxBsJQfY9BnRyq0a2DCHB3dsgT/cpEYGbLs77j9VBM+3eA1TuQ8zw1C
	EXjI2QrrH7tC9+6s2k+48GI00wEBA8tA=
X-Gm-Gg: AZFdTZclTbj5O+VYVJHO3dCy2Zv4TJRuYJSyCRX6xt5AckiT5HhT27GhpCt+1KUZd+K
	lCQP44XPaRmoEjaD+1wXoWR4yL3nzuzonXcdPHie5yFj46Jrl8tlGJYPd3LgkGvYmz5teucbFP5
	OO9eA9Fg4J/TeNQXXjXXzbniETBqlUTbzxoP8bxmujlnOdB+VHmyVvsYNIkOS0R663K0Gqi0wUb
	iGLtaPh3sKCu/5YJF6H6bonaaf8wDynyAGRW5RGhED2Gnc99tDyK6RsKc/Iv5OHaxLQsVOyapsW
	HQha4qbUb7S89ytnWF2IZNeHIIgDQkZGGSYYhobNcS/pRr4521tnpvOnF242uNayy75HzUgQBOp
	CFr5+8cCF76NNKMuVFqrCLtl4/Oa6cqUiJWU=
X-Received: by 2002:a05:7022:1583:b0:1b4:fa58:9d3 with SMTP id
 a92af1059eb24-1b5568ac1e3mr44251585c88.24.1796307661494; Thu, 03 Dec 2026
 06:21:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
In-Reply-To: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:20:46 +0100
X-Gm-Features: Aa3M54oXn9uJ6kXFjuqw_5dvLn5wvoF_k-j1qOg3FxYRd7TctB7Jm7FJ-wSKZyo
Message-ID: <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
Subject: Re: [PATCH] PCI: mt7621: Release port reset controls on probe failure
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_062102_893042_A8629207 
X-CRM114-Status: GOOD (  26.05  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for your patch.

On Thu, Dec 3, 2026 at 11:42=E2=80=AFAM Yige Jiang <yigejiang86@gmail.com> =
wrote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port and adds the port to pcie->ports. If a later port then fails
> to parse, for instance because its PHY or reset GPIO returns
> -EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
> controls of the ports already on the list. A failure of
> mt7621_pcie_register_host() returns without putting them as well.
>
> On the next probe attempt, of_reset_control_get_exclusive() for an
> earlier port finds its reset control still acquired, warns and returns
> -EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
> probe continues with an error pointer as that port's reset control, and
> the later assert and deassert calls warn and fail.
>
> Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
> failure path already does.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Based on linux-next next-20261109 (630059a5a632).
> Compile-tested: arm64, GCC 14.2.0, W=3D1, CONFIG_PCIE_MT7621=3Dy, COMPILE=
_TEST=3Dy; baseline and patched pcie-mt7621.o, no new warnings.
> No hardware or runtime test was performed.
> Hit when a later root port's PHY or reset GPIO defers (or its DT node is =
malformed) after an earlier port took its reset, or when pci_host_probe() f=
ails.
>
> Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak on =
PHY initialization failure" (now in linux-next as db7c929526a3), which cove=
rs the mt7621_pcie_init_ports() path; this patch applies on top of it (chec=
ked against next-20261111).
>
>  drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controlle=
r/pcie-mt7621.c
> index 79f973f8a605..2e5f42cbefb0 100644
> --- a/drivers/pci/controller/pcie-mt7621.c
> +++ b/drivers/pci/controller/pcie-mt7621.c
> @@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct platform_device *=
pdev)
>         err =3D mt7621_pcie_parse_dt(pcie);
>         if (err) {
>                 dev_err(dev, "parsing DT failed\n");
> -               return err;
> +               goto remove_resets;
>         }

This is unlikely to happen. However even that, reset resources are
handled and removed internally on mt7621_pcie_parse_port() on this
path when reset is already got. Thus, this is not needed at all.

>
>         err =3D mt7621_pcie_init_ports(pcie);
> @@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device =
*pdev)
>                 goto remove_resets;
>         }
>
> -       return mt7621_pcie_register_host(bridge);
> +       err =3D mt7621_pcie_register_host(bridge);
> +       if (err)
> +               goto remove_resets;
> +
> +       return 0;

This is correct, though. This calls internally to pci_host_probe() and
if it fails we should properly remove resets.

Can you send v2 with only this change?

>
>  remove_resets:
>         list_for_each_entry(port, &pcie->ports, list)
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47

Thanks,
   Sergio Paracuellos

