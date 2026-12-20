Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41637606A325
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 15:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K48LY9C0;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=VWuqyVPc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z8HcwM/k5RGtihBdB5udQjjQb/SA9mwqVFSOKS4m9Y4=; b=K48LY9C0bRebzm
	8w1yWevLUgrzO9pqxD4h3QKa8WXXin53p0yQDkD9jP16HFY9r9cTH8mbBgqRBPVBJTszBjUtb5P2N
	SQB+112N96ZxeSLz3BBbFuIAXoV0bsQfwWdu0b1btU/OMfnHdXY9Xhux3mHIhBH26d/W0yNwf5SM0
	iqCRMj+ZNi1pUwyKJMF2tRgv0t2HTxwfWKKRTRokSTnGAIhOFJ26vhAf3GfQYX83U/fmj+X8AUEGK
	TJf8Hr8gf0GK7iv+rzzjzA96Fxa0vffbnmAk8j9OmmwdRpIoW0KBzeYkQMTHorOy/RUHGKY7+rOmV
	S9gBXYNgi1s5lcl4Y+MQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIv3-00000006SQl-3jnd;
	Sun, 20 Dec 2026 15:33:53 +0000
Received: from mail-43102.protonmail.ch ([185.70.43.102])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIv0-00000006SPU-0mcr
	for linux-mediatek@lists.infradead.org;
	Sun, 20 Dec 2026 15:33:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797780827; x=1798040027;
	bh=z8HcwM/k5RGtihBdB5udQjjQb/SA9mwqVFSOKS4m9Y4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VWuqyVPcnx/J3y8CuPC/zm3PuY8ReWL5CXQyYBoXFHlzVBgiivN7lYbthaHdEGj07
	 /hP3HYEC4Itd1VHLTaXUHsAizILxheUkssAtrRF34ezg36i53e+H/mGPjL7gGtayXp
	 U4FgxBkjoZTkk9ThC57Z59WuK69IzTPtk8Abdqmq/GmXK3F6hJ9+jLPpIRaXUnnr66
	 WXbRDUdVFUK3JsB2oWU2lWcesr+VbVzcPbK+CQBAmJuOpJbcmOhew1+91nLCwWsbSG
	 UQ+3zfd/T6HzthSqpmcpl6SMpXlzoFsvvkl3Au5zmydYaAhvYuOneaJTOvuDviX+uB
	 u0SHTFKqPY78Q==
Date: Sun, 20 Dec 2026 15:33:41 +0000
To: Jonathan Cameron <jic23@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 4/4] iio: adc: mt6577_auxadc: Add efuse calibration support
Message-ID: <eSv9h5c86zKNMnW3kEqw0h7onEFEkKsyeVCglDtxKjEaYDMHxl5xXK-4SOm_tvd6b8v3FUXPJ2TauL-Tkdm70x25ukRJANfnAtKzCWmH1rs=@protonmail.com>
In-Reply-To: <20261220151955.2032643b@jic23-hlaptop>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com> <20261219-6768-adc-v1-4-6f05e5eb6d37@protonmail.com> <20261220151955.2032643b@jic23-hlaptop>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: e28de1915873a82aa9361a22ebfe52e8ed8af075
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_073350_377120_37D491B8 
X-CRM114-Status: GOOD (  16.62  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, December 20th, 2026 at 5:20 PM, Jonathan Cameron <jic23@kernel.o=
rg> wrote:

> On Sat, 19 Dec 2026 17:05:00 +0200
> Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wro=
te:
>=20
> > From: Ben Grisdale <bengris32@protonmail.ch>
> >
> > Commit 6d97024dce23 ("iio: adc: mediatek: mt6577-auxadc, add mt6765
> > support") added mt6765 support with mt_auxadc_get_cali_data() that
> > returned passed parameter as-is, without any processing. However, SoCs
> > compatible with the mt6765 auxadc support calibration for better voltag=
e
> > reporting. Add support for efuse calibration in the auxadc driver.
> >
> > Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> > Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6768
> > [rva333: reword commit, clamp result to 0, use FIELD_* APIs]
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>=20
> One question inline.  I'd rather not generally add prints to the kernel
> log.  I guess there is no other way of telling if we are calibrated
> or not, but it would be good to understand if expectation is that almost
> all production devices will have this calibration.
>=20
> > +static int mt6577_auxadc_update_cali(struct device *dev,
> > +=09=09=09=09     struct mt6577_auxadc_device *adc_dev)
> > +{
> > +=09struct mt6577_adc_cali_info *adc_cali =3D &adc_dev->cali;
> > +=09u32 val;
> > +=09int ret;
> > +
> > +=09if (!device_property_present(dev, "nvmem-cells"))
> > +=09=09return 0;
> > +
> > +=09ret =3D nvmem_cell_read_u32(dev, NULL, &val);
> > +=09if (ret) {
> > +=09=09if (ret =3D=3D -EOPNOTSUPP)
> > +=09=09=09return 0;
> > +
> > +=09=09return dev_err_probe(dev, ret, "failed to read calibration data\=
n");
> > +=09}
> > +
> > +=09adc_cali->cali_en =3D FIELD_GET(MT6765_AUXADC_CALI_EN_MASK, val);
> > +=09if (adc_cali->cali_en) {
> > +=09=09adc_cali->cali_oe =3D (s32)FIELD_GET(MT6765_AUXADC_CALI_OE_MASK,=
 val) -
> > +=09=09=09=09    MT6765_AUXADC_CALI_OFFSET;
> > +=09=09adc_cali->cali_ge =3D (s32)FIELD_GET(MT6765_AUXADC_CALI_GE_MASK,=
 val) -
> > +=09=09=09=09    MT6765_AUXADC_CALI_OFFSET;
> > +=09} else {
> > +=09=09dev_info(dev, "Device not calibrated, using default calibration =
values\n");
>=20
> That's a little noisy but I assume we don't expect to ever see this on pr=
oduction
> devices?

Ideally yes, production devices should have calibration fused, though
in practice it depends on the ODM. One ODM may decide to fuse, other
may not (especially on relatively old devices).

This behavior mirrors auxadc_thermal.c driver, which also prints dev_info
for uncalibrated efuse values. If you prefer dev_dbg instead, let me know.

Best regards,
Roman

