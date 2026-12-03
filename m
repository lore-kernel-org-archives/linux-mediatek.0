Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5200E606A335
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 14:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y12CRRMg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRFAoUk+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=; b=Y12CRRMg0wGYir
	BvZvlGSlfigv5Xq51g+IWpj4uPV7WevR8MAk8+wYFeN07LQD+ohCpyhA1bKDVk8x0UFQ4Bd6sgc0J
	CUMP6SzuGtMpCz5lCxaHKP7f/cB5r9/oHg2fOgRkWNF1ZepXYDa2wkxKz4QJ/EviSFaN5Oa8/D2cX
	Fga6A8Vli+4peeVA22tcAljbo4jMkQaAl/e14ZFDn7qiv88pXxIfhN7a/tSgcUHryOVov/rhBAhf6
	DBIO+ajQjcEInz+7bfGceTLyTpMTCD60S4+0KtuGgpiYi9OHTgdxS/cbzjHvNNsdM2deIphKsYAkk
	l+LghNoAowlyJWeloH4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8DI-0000000F1ys-01kY;
	Thu, 03 Dec 2026 14:55:12 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8DE-0000000F1xc-0aOo
	for linux-mediatek@lists.infradead.org;
	Thu, 03 Dec 2026 14:55:09 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1a2af4c8d00so5840670c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 03 Dec 2026 06:55:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309707; cv=none;
        d=google.com; s=arc-20260327;
        b=GOSZ7fZXCtcJpUg6sKSpLMBIU69L1IQdRv/18IOmQhkwfeSs6blahAM38qxHdZTAlS
         Qh13FKog1/V++0H+g3roem/TvVU96b+DZ3hxCBhlOqt2Oo1Lcc90tFbRnqi4WLXT3HWm
         mdzEou4xnUztJ3a7o6nd5Ar1wgo3YqFMqPT2HfX+ipa8oG+ZtUJaoE8SFFf46OHKOqs/
         bmYVaJ+ZrUlo9XKYwVdunQg7M0rqpLeuGugmI/XVcvUloG/g1kInn5X+awgMNNLpH39J
         d6TODSIYkcXLNGmL1Ye+EOg8wGiEf24dSXpZ0tKv1Av2DTsO9J6obQoWQLl5zZFpQ1Uk
         P7Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        fh=0/O76SiOourMmjlDFvSzC+6W9x9pera6/eErLZrRV9U=;
        b=jOeQbYcqCScAfEk4OrsMwIkTh9JzSxqwuxEo1sSDSgOVYCIM0lJO2MGmhnPmfRYbzT
         w3DEcjYcsKCKT7FkEeuXrqsySmnwOp0nElN+k/NAX0xEN4Ju36KzA/TOxAjsxYoGNhHE
         69RLHlbvqRa/d4EO5oKJHFdmHAzpRS49Ygg6Wox1MetB3sFn/L6RswtkUJ83XZe+M4qn
         TvvUqSCS1Vv1JQ80svfinilTbyGfCKRTaOAgOq0H3gkume39hfVM3BsTW3p93SGAfSMr
         aPjmDK6b4sA47FTJ/FVYEiew3ZRaGHraYRzahwc8BsrKYErZUVAEnPryPG88Dj3JwYin
         xk2g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309707; x=1796914507; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=dRFAoUk+Dqn8nh81ibhmffc68crXYGsRIffRPQuvaLH2JzlcyP4nZPVc4gaDfjk/cI
         C2/3a1jK17ft3UzE5JQzX7cZxrWMOLYSJf3j086Ynli9PWZVi3Ir30C2/nmCUVuBbuse
         WGhzLJHYJcrB5A5m7Fjjn+0+WZ0omF2dWekmXOlWTusxOUPajj8NtIpNDne7bXdMdzI8
         bhEH7+VtQGyW5hSdayL69AABKDZQe00WcQrYQNZTbTX0kOGPNxZ//xzeDd2OIN+bHLDg
         8Hy4hsbqWr7DDQ3QqGInq3YvHvsbi06Ifc/GGKqnht3Es6Zc/6kARMqZd80X02iiRPzx
         Lmiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309707; x=1796914507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=GsY8Jfwchw9nJ3CE9VkUHTz2JwHU4aSQhZNjrIsY/Rki/6RkIYLiV2YVf0FOlpSSsF
         L3Vb6ojl0DsjvJ7lJzmAzzrxSaR0/Ztpeo5zGdGe2GkbDXa5W8OkYlR1k0gLWZe4/wWh
         i0jGZ7+JNtCo/D6l/0oA+MLevf6arDNuO6KbV43IpUZKU53RTkOFEidYx7fvc+wyOly6
         XUF0QLoNTUKU6FZ8i3w1S1dWnV1Tyj5IbFeByw7ew3NjtvgNGPigQP3MV3riQr2woZdE
         789IRzaFvJXwrT/WkzCBSH0isL4NWmAUmd5wiq8lvgNZRouMYmj0xzJFAKHT5vpoKl0v
         E/pQ==
X-Forwarded-Encrypted: i=1; AL+hErHVH1jdJ1lCKrlOyKeVN7Aov4Z9YccJt1NVxDftyo2FuLhxe+ly0cVpcJYpaXLEO7pKHkRrZpx09jxU1JUdpg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/aMqVb0q5kCpjDQNY0PUGExhsUH8dRK/2Sc3lRNicqIHkEHU9V
	tyqTqM1Aiy5mEq9h1jth1qGi/LZFult/eS8dz+zv+hP89m8DcGjt1DeywVb32vzaSb/KVTZtxz1
	3yTudcxUoDiTetbYHMSjMGFXDMI44LOk=
X-Gm-Gg: AZFdTZdrpRBd669g0kztoDAENO07acup/hivMlcGAV3VMIhnb3n0j7kQssuksOv4uzK
	UyRQE+itdM2u/4YdRCeTFvzp1ZUWp/lS87xwSEv8gJFtsB4emJK6nnOsyZk2BpKrsEdLO1T7XTR
	cM68j9OjPCSaaGkzLZGrTwu+Znw0Dzp/G3BRv/I97WY+lH25SjZ9w0zp96NVy/wnCEGBz/MPZZw
	ZzTg45WAKHJKVlGIBaPWCQVW8Qhr4LmcyGU5In9eKdzKsKFIAjru6z6cM83Frb+jNC2HjGT6Lbe
	a37Xcd4ZlK54g5Ffg83u0U9MDmvFAwIEAyjohM5JDa8MpwwaiWqj0nYCnzjw9kJ4sCoT0Frs3Dd
	uKFZA7vLomXm9xDspwsvp5e+hwkhiyCFaFw==
X-Received: by 2002:a05:701b:42c4:20b0:1ac:9ecb:acee with SMTP id
 a92af1059eb24-1b55feaa3femr40883815c88.39.1796309707112; Thu, 03 Dec 2026
 06:55:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
In-Reply-To: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:54:51 +0100
X-Gm-Features: Aa3M54oKbBSDqWxpyjG57z-JrSyYfgAvx0rXIqHLKMO1wzL5P6yZxfy8plr7FIs
Message-ID: <CAMhs-H-nt1tGZPqmPLvWzJoEjxkwc8Yz8Y9aPJ5QoDFg0wu+PQ@mail.gmail.com>
Subject: Re: [PATCH v2] PCI: mt7621: Release port reset controls on host
 registration failure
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
X-CRM114-CacheID: sfid-20261203_065508_180382_38B660E7 
X-CRM114-Status: GOOD (  13.68  )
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

On Thu, Dec 3, 2026 at 3:51=E2=80=AFPM Yige Jiang <yigejiang86@gmail.com> w=
rote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
> error from mt7621_pcie_register_host() without releasing the reset
> controls for the ports on pcie->ports. A subsequent probe can then
> fail to acquire those controls.
>
> Use the existing remove_resets path on host registration failure to
> release the controls and return the original error.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Changes in v2:
> - Drop the change to the device tree parsing error path, as requested
>   by Sergio Paracuellos.
>
> v1: https://lore.kernel.org/r/rc-b1-20261110-vc-184-61b6257957f3@gmail.co=
m/
> Review: https://lore.kernel.org/r/CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFa=
R50eqS_UxAkw@mail.gmail.com/
>
>  drivers/pci/controller/pcie-mt7621.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Sergio Paracuellos <sergio.paracuellos@gmail.com>

Thanks,
    Sergio Paracuellos

