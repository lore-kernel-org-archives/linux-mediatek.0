Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6BF606A698
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 14:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BJl/TZMA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfP7soxn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=37L16kTNskixuVmKv9R4wjjzerSn24cmIG6Owcpsc8E=; b=BJl/TZMAjTIW9d
	Zk5qWTCqhc7s6MT9/VlQFBhNa/GsF2Xhg9cViYVM9bYg8HNoLdtdCljfTFWkYiBkPft1antVs8yHu
	S5sV/J95tmuCbGEDpQOHMXxY/l5lvK7no9UFcOTKHi46Aj0ZVR1vF3vgswIWv8ytssT8uxPB7adld
	JZcIfjlCvQDo552FnW/lyvQuJqEAPhOzvokPP4tVg9pfUyH1XOIAQYQUGuDaJ2ZptS43ai1kc+JsS
	weviQqVauxDpxvwqVyMjOiieI0wvV62aude017IicavPe03ltREX9vUY3qj/YkFuSs+inJ2H0cu1u
	mGTmw17twDE7orObMcug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8BC-0000000F1Pc-0ltF;
	Thu, 03 Dec 2026 14:53:02 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8B9-0000000F1NY-2bmR
	for linux-mediatek@lists.infradead.org;
	Thu, 03 Dec 2026 14:53:01 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8d1aec63541so3195965b3a.3
        for <linux-mediatek@lists.infradead.org>; Thu, 03 Dec 2026 06:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309579; x=1796914379; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=37L16kTNskixuVmKv9R4wjjzerSn24cmIG6Owcpsc8E=;
        b=FfP7soxn+ZdjqFg67GGmvGQ7gG1YgJEnrvrtyM/0YBQQGc+XMFzpINbZNKqLDjP2kn
         IWSxGHKF4nf/re8V4MsdIKvYoAWA0kGy/fTerLaA/zVj57QpkzGRNqqCdOESebHtcHCb
         wlgonUGTo1igdcsCnCZR1e6Kk2aJoE0sTXuj3zI65jZN1V98aR6ff1U4RvkTKNK1B+5H
         WZAcuPYVayg8FT7u+1gC38waDrygDNOQfPVsJYJnddYFJJA19Dsz6XOQroLRTcpGsHqy
         TZOLfsXp58MsUTrrQ6UEMWZqqQudvaMJaOCaOGC3HPQRHxF4iutQLEUGtIh0lciS6Te8
         dIKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309579; x=1796914379;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37L16kTNskixuVmKv9R4wjjzerSn24cmIG6Owcpsc8E=;
        b=xToS7DyyW7mWCKcSXpHrkcuGsrvEkSHCT+g+0hTe3YFZ2bfrUb5HQtib8Ca/cjBn5b
         2yMAwF/jeJ6A1ipZORTrpyz8ZKJ+3avUEbE40wXtne2VUah2gi9IZrcYAzFDlML6IeJX
         2GqUFu52SOjbOBqyl3x91syGfwzHrsuUi+UUIiT2qCj+xtFkGpXriGboV1Z9tYu0LE8w
         muk6cGQt+IquUCcumdp2CWa47H32hGKRpy/60HyFeZnReOhYl+v+H4Jn19kQzvXAppZU
         VkL6VnOMgLyPeKmPLkNZbN8dA3FvqDDs/dWt9MbxfpHk2nwb9T3/z4ZeIrSk3+gEXXkW
         879g==
X-Forwarded-Encrypted: i=1; AL+hErHBCtRkc9NK3MvImbTw+H6O4mrPgNK6D+XUIrUhuxmItZB2ofy8VwNCw+1lGXVU1iujOAMYnolkgPRw7IxFPw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9uGXMlCSwrnuF6WNikQYMuQppIfBpCZ8+EFo39IKi4kmSSAwFr
	w+Baxl+1f6/bS99DG5e9gmSErdQGreCowJrW9LjB6ssHxCZPGiPu2Po=
X-Gm-Gg: AZFdTZe4CHBeLct62ZKqjnjGsMKXofXejSEHqn0+xgxA2TccCSHPT6XBKGt17bk6sCU
	PE123fTSFyx2GHScDMdEnut7LlANs1thhKcBHFhDLQQN4j+JDo3Zm22Bs0W6CutombgjaCiVgJt
	FAfsi1Gw2xessCPD0bqv5nOkLMKrKtSSKYMmQzXMNsAe8aNDoFNCQ6SA4KsWtC9hKwzLCETYaP0
	LIH3sDkFUb9zo8K3laI/hWu6Pm/1a+vFAwkqQ1Wi6vEKcB3pOd2/5QZQHFEtwz/Jax+p1qKl7/v
	tOib3HQ6eOhnpX8rIzHWuPZ+SdjcJQkfmCHdpppcU28SGzsK6tkp1oM/f6rAdzl4gto/KcYvR1s
	EOmTdiKkDEHg53AjiRGGY4TaG9jVEK25F7q+Yw4BGnkW59y9H+U7eE5oJZ7UebN/2NeL822FW0E
	A0yv0e+FJssnbv/vRWzVoDJNA5R1YjpfJB4YY3yWKA22X3urdy2akPmSVITmAs160vBvYK4fktL
	oM6zMhV93DQk0t6QTT2jOEJevozvjZDgcVfLW7e+QKDQjVJNGYb4u0WCBRiABVN7xTB+59gUwZl
	8Lwj0b34irm6SkkyaXimdnH4bDdxZ8KyOWRSjMUJwqgy6/Rs53EBKZNZcZiU
X-Received: by 2002:a05:6a00:420b:b0:8dc:d264:1841 with SMTP id d2e1a72fcca58-8dcd2641a31mr2413515b3a.28.1796309578100;
        Thu, 03 Dec 2026 06:52:58 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:98c9:2a07:bd34:e694])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm24207908b3a.28.2026.12.03.06.52.54
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:52:57 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] PCI: mt7621: Release port reset controls on probe failure
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
Date: Thu, 3 Dec 2026 22:52:42 +0800
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?utf-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Rob Herring <robh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5B25E65D-F789-4ECD-A491-E87E6A2DA2E4@gmail.com>
References: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
 <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065259_666920_9C6080B8 
X-CRM114-Status: GOOD (  23.58  )
X-Spam-Score: -1.9 (-)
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

Thank you for pointing this out and V2 has been sent.=20

Best,
Yige

> On Dec 3, 2026, at 10:20=E2=80=AFPM, Sergio Paracuellos =
<sergio.paracuellos@gmail.com> wrote:
>=20
> Hi,
>=20
> Thanks for your patch.
>=20
> On Thu, Dec 3, 2026 at 11:42=E2=80=AFAM Yige Jiang =
<yigejiang86@gmail.com> wrote:
>>=20
>> mt7621_pcie_parse_port() takes an exclusive reset control for each
>> root port and adds the port to pcie->ports. If a later port then =
fails
>> to parse, for instance because its PHY or reset GPIO returns
>> -EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
>> controls of the ports already on the list. A failure of
>> mt7621_pcie_register_host() returns without putting them as well.
>>=20
>> On the next probe attempt, of_reset_control_get_exclusive() for an
>> earlier port finds its reset control still acquired, warns and =
returns
>> -EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, =
so
>> probe continues with an error pointer as that port's reset control, =
and
>> the later assert and deassert calls warn and fail.
>>=20
>> Jump to remove_resets in both cases, as the =
mt7621_pcie_enable_ports()
>> failure path already does.
>>=20
>> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host =
controller driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>> Based on linux-next next-20261109 (630059a5a632).
>> Compile-tested: arm64, GCC 14.2.0, W=3D1, CONFIG_PCIE_MT7621=3Dy, =
COMPILE_TEST=3Dy; baseline and patched pcie-mt7621.o, no new warnings.
>> No hardware or runtime test was performed.
>> Hit when a later root port's PHY or reset GPIO defers (or its DT node =
is malformed) after an earlier port took its reset, or when =
pci_host_probe() fails.
>>=20
>> Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak =
on PHY initialization failure" (now in linux-next as db7c929526a3), =
which covers the mt7621_pcie_init_ports() path; this patch applies on =
top of it (checked against next-20261111).
>>=20
>> drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
>> 1 file changed, 6 insertions(+), 2 deletions(-)
>>=20
>> diff --git a/drivers/pci/controller/pcie-mt7621.c =
b/drivers/pci/controller/pcie-mt7621.c
>> index 79f973f8a605..2e5f42cbefb0 100644
>> --- a/drivers/pci/controller/pcie-mt7621.c
>> +++ b/drivers/pci/controller/pcie-mt7621.c
>> @@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct =
platform_device *pdev)
>>        err =3D mt7621_pcie_parse_dt(pcie);
>>        if (err) {
>>                dev_err(dev, "parsing DT failed\n");
>> -               return err;
>> +               goto remove_resets;
>>        }
>=20
> This is unlikely to happen. However even that, reset resources are
> handled and removed internally on mt7621_pcie_parse_port() on this
> path when reset is already got. Thus, this is not needed at all.
>=20
>>=20
>>        err =3D mt7621_pcie_init_ports(pcie);
>> @@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct =
platform_device *pdev)
>>                goto remove_resets;
>>        }
>>=20
>> -       return mt7621_pcie_register_host(bridge);
>> +       err =3D mt7621_pcie_register_host(bridge);
>> +       if (err)
>> +               goto remove_resets;
>> +
>> +       return 0;
>=20
> This is correct, though. This calls internally to pci_host_probe() and
> if it fails we should properly remove resets.
>=20
> Can you send v2 with only this change?
>=20
>>=20
>> remove_resets:
>>        list_for_each_entry(port, &pcie->ports, list)
>>=20
>> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
>=20
> Thanks,
>   Sergio Paracuellos



