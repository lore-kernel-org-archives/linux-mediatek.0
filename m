Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E006606A32E
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 09:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uo0SAANs;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vroDD5Dk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tm9sfNNpu0xEKPanyatIp5YHzUBzwxpL3y7NWUJz7m4=; b=Uo0SAANs5sPYZJ
	SmL2NXyI/BbdaQeb8280jS6hBbIrBhKfo5nCAHhMVCpXjUldxYEMvfDj6bF5Ja2j/ShmtEzB1ZJ9j
	2t1JutK/Z3APatG4a/gM7XDCgM+e0XDrVmcqgmCH4iMdy3+DpWtbuZuUJg/HPyRhtQvfqc7f9ZlhC
	+/8DJoIvoViEus/MCNDe5JkrPZcs0PJjShZLNlew/fyDpmxT7pXdPtsxMgSZWp1V/FjYAaTLoa0l2
	nwIyUpVEiOn+Ua8MLRDi/dblpTeb1Z957EBhKRqFEWIrZFSMFDa0oYdkd7mKhmpXHB32q21nAlX4g
	h21M+epP+azp6oYJhvXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgAH-00000004ThI-3EAe;
	Sun, 13 Dec 2026 09:46:45 +0000
Received: from mail-244122.protonmail.ch ([109.224.244.122])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgAE-00000004TgJ-1Avu
	for linux-mediatek@lists.infradead.org;
	Sun, 13 Dec 2026 09:46:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797155199; x=1797414399;
	bh=tm9sfNNpu0xEKPanyatIp5YHzUBzwxpL3y7NWUJz7m4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vroDD5DkTOqa9x7wj60mW99BmfjEKDHXfRVb+Px/EMxHfj/R1Kpu7ts2KX6tjgKfW
	 HoGy4sS+lSZ7AnQeFW815k7+FCJU5qJDrXFAOgB4tiKOde03Hfxcqu0nhz0VMUjrLF
	 0NaxVU02ja43Mfcjf2elLqEzxXA1DKvWqKeIhT9AuLdhazTaqwJ3f4lyPQj+jMvNhp
	 fUb94sET3yJxh+Cmbv78iNgG4rOtNKfTijn4E6ho3Q/1IzU35+925+cXrF1XrpW/MJ
	 gADnBfvInL8uuIAm+lNZvBRpCMUIuRF0Uh1kc2fZCedMPJMg3jfRGcwwCXZUo1ZcMt
	 r5Hcp4BuDCmpg==
Date: Sun, 13 Dec 2026 09:46:37 +0000
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
Message-ID: <RDnDzSZWplWoK-RyYBxJEM9XYj-i3yAu0ZioNHkhs9HLIjRsM7hKfwvSdxr_NkfTWh_1LsREY2VwbUcNbbDSYZNpKWZ4wyFkd-cxgdnOCj0=@protonmail.com>
In-Reply-To: <20261213093327.1123580-1-venkat.yadlapati@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com> <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com> <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com> <20261213093327.1123580-1-venkat.yadlapati@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ab4122db166aa537fd51aa4025d5cdce43484faf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_014642_480096_BE62BA00 
X-CRM114-Status: GOOD (  18.16  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, December 13th, 2026 at 11:33 AM, Venkat Yadlapati <venkat.yadlap=
ati@yahoo.com> wrote:

> Hi Roman,
>=20
> On Sun, Dec 13, 2026 at 09:17 UTC, Roman Vivchar wrote:
> > This is the wrong layer to handle this. Nearly every mediatek mobile So=
C
> > since early mt67xx (and even some mt65xx!) has this exact issue, includ=
ing
> > many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
> > properly.
> >
> > This should be handled at the PHY level instead. Take a look at the T-P=
HY
> > draft [1] and check if XSPHY has similar way to force role.
>=20
> Thanks, that makes sense. I followed the MediaTek downstream driver,
> which forces VBUS in the MTU3 device MAC (U3D_MISC_CTRL) for this, but
> I agree a fix in the PHY would cover the MUSB SoCs as well.
>=20
> The XS-PHY has the same U2PHYDTM1 register as the T-PHY (the driver
> already uses its FORCE_IDDIG and RG_VBUSVALID/AVALID bits), so I'll try
> your approach there: force VBUSVALID/AVALID/BVALID and clear SESSEND
> when the role switch sets the PHY to device or host mode, and let the
> OTG mode drop the forced values when the Type-C controller reports no
> attachment. If the device MAC then sees the session end by itself, most
> of the MTU3 changes in this patch should go away.
>=20
> Is your T-PHY patch going to be posted soon?

We're mostly busy with mt6797 right now, where I can't test role
switching due to lack of an OTG cable. I'd rather not send more
mt6768 changes until at least initial DT support is merged.

> I'd like the XS-PHY change
> to follow the same scheme (a per-SoC flag in the platform data rather
> than a DT property), and to point at it in v2.

I'm still not sure if it should be per-SoC or DT properly. On mt6595
VBUS/ID pins are physically present, but as far as I remember, from
mt67xx onwards they were completely removed. Your pinctrl driver
should tell if you have physical pins.

Best regards,
Roman

