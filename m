Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B60606A338
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 11:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zAJG9uOp;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=JA2cD6hb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pApqkToyliA9QUm9hFzC0gPDxYUzlg7rxS/QQ1bhEPY=; b=zAJG9uOpfE4ykA
	kQdD8WIugJdx0h7OFJYB24y2CRvfZhwr6mOHB+rT5i2wp1dL3ySHAA3NsrD2ulEhN4/xqdJvm5bvn
	/rviPnRRUdvO4b0HS7DVquv31SyB3Gi3SNnV9GB+0YmryuTBORlGRPTjXu1YON3LyhhAenC6PUfQg
	qQhj37RDQ3o0vGGzEwVMX+Ltx+ak3Az3Ei6PEkBV6KUdXY8CMwvvCBOLmHSxS3JJR2MQKAPjga6DK
	B64Oj2UXjvZ+wFEtYcmGs6tyu22BaaE6YxvcFiE0AQPP2FdSBNDYdLG2eJM7ahm7q+0K8T18c2qHj
	PWibpGT3XHGiIn58Fabg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfboC-00000007rYI-1TC7;
	Mon, 21 Dec 2026 11:44:04 +0000
Received: from mail-24418.protonmail.ch ([109.224.244.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbo9-00000007rXB-1J8E
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 11:44:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797853438; x=1798112638;
	bh=pApqkToyliA9QUm9hFzC0gPDxYUzlg7rxS/QQ1bhEPY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JA2cD6hbaZEnn2b+JTqBDi1vBfjTrq/CdFtaf4kCb61S/Kua0A4LNcC7xXJr0lQTb
	 9mWiOO+h7SVseaJWcesJt3w6P6VMHRosGQlZAUcxPhr+cnxsItSO7L34h5M7x95RcG
	 8iApMvL5EbfxcIRiIhH66XkQrOLDzAHd7cjb4GWdomDZki13+e5D0UvueUhvA8iezz
	 iGnQfzfTXwZ+td5YbMPP1pgS/dvnHJznFIP1y5bKWGvZHzQQfqWyyieevWVBXIxdJJ
	 lXSN1+zNBy2qfHVZ1CSkB5wJNk9E5J5YqbJEqzoE62Dnd7HZp/v/1zllSB/GcLiDWJ
	 1WEDPMJTWTn6A==
Date: Mon, 21 Dec 2026 11:43:51 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>, linux-pm@vger.kernel.org
Subject: Re: [PATCH 3/3] pmdomain: mediatek: add mt6768 support
Message-ID: <CvvknyWU_lOe-UtlWPCs0RZiREBpCTSZ7pcuEDWfwe5Md4SVOLSPkji8ma8MSLIdtPvBZKysAMiz0CCaXIhb89ZqBd511qJxBvEkIKmd5sQ=@protonmail.com>
In-Reply-To: <9b703128-d239-40dc-89c8-6b979660106b@collabora.com>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com> <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com> <9b703128-d239-40dc-89c8-6b979660106b@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 12a1a246ef48df1bb8619c155b1176bd21f47dc7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_034401_509791_D5E79BD0 
X-CRM114-Status: GOOD (  19.78  )
X-Spam-Score: -2.5 (--)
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

Hi Angelo,

On Monday, December 21st, 2026 at 1:36 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 12/16/26 21:31, Roman Vivchar via B4 Relay wrote:
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > Add support for mt6768 SoC power domains. IFR (INFRA) and DPY (DDRPHY)
> > domains are not included since Linux must never touch them.
> >
>=20
> Is INFRA just a power domain with MTK_SCPD_ALWAYS_ON cap?

No, as far as I remember, even adding this power domain with this flag
or pd_ignore_unused would make the device hang. I think it's controlled
by SPM anyway, so linux shouldn't know about it.

>=20
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> > ---
> >   drivers/pmdomain/mediatek/mt6768-pm-domains.h | 265 +++++++++++++++++=
+++++++++
> >   drivers/pmdomain/mediatek/mtk-pm-domains.c    |   5 +
> >   2 files changed, 270 insertions(+)
> >
> > diff --git a/drivers/pmdomain/mediatek/mt6768-pm-domains.h b/drivers/pm=
domain/mediatek/mt6768-pm-domains.h
> > new file mode 100644
> > index 000000000000..f147fc33d418
> > --- /dev/null
> > +++ b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
> > @@ -0,0 +1,265 @@
> > +/* SPDX-License-Identifier: GPL-2.0-only */
> > +
> > +#ifndef __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
> > +#define __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
> > +
> > +#include <dt-bindings/power/mediatek,mt6768-power-controller.h>
> > +#include <linux/soc/mediatek/infracfg.h>
> > +#include "mtk-pm-domains.h"
> > +
> > +/* Bus protection masks */
> > +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP1=09BIT(7)
> > +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP2=09(BIT(3) | BIT(4))
> > +#define MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2=09BIT(6)
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP1=09BIT(13)
> > +#define MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1=09BIT(18)
> > +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP2=09(BIT(14) | BIT(16))
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP1=09(BIT(19) | BIT(20) | BIT(3=
0) | BIT(31))
> > +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP2=09(BIT(16) | BIT(17))
> > +#define MT6768_TOP_AXI_PROT_EN_MM_STEP3=09=09(BIT(10) | BIT(11))
> > +#define MT6768_TOP_AXI_PROT_EN_MM_STEP4=09=09(BIT(1) | BIT(2))
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP1=09BIT(25)
> > +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP2=09(BIT(21) | BIT(22))
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1=09BIT(20)
> > +#define MT6768_SMI_COMMON_CLAMP_ISP=09=09BIT(2)
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1=09(BIT(19) | BIT(21))
> > +#define MT6768_TOP_AXI_PROT_EN_CAM_STEP2=09BIT(20)
> > +#define MT6768_SMI_COMMON_CLAMP_CAM=09=09BIT(3)
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1=09BIT(31)
> > +#define MT6768_SMI_COMMON_CLAMP_VENC=09=09BIT(4)
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1=09BIT(30)
> > +#define MT6768_SMI_COMMON_CLAMP_VDEC=09=09BIT(1)
> > +
> > +static enum scpsys_bus_prot_block scpsys_bus_prot_blocks_mt6768[] =3D =
{
> > +=09BUS_PROT_BLOCK_INFRA, BUS_PROT_BLOCK_SMI
> > +};
> > +
> > +static const struct scpsys_domain_data scpsys_domain_data_mt6768[] =3D=
 {
> > +=09[MT6768_POWER_DOMAIN_MD1] =3D {
> > +=09=09.name =3D "md1",
> > +=09=09.sta_mask =3D PWR_STATUS_MD1,
> > +=09=09.ctl_offs =3D 0x320,
> > +=09=09.ext_buck_iso_offs =3D 0x398,
> > +=09=09.ext_buck_iso_mask =3D BIT(0),
> > +=09=09.pwr_sta_offs =3D 0x180,
> > +=09=09.pwr_sta2nd_offs =3D 0x184,
> > +=09=09.sram_pdn_bits =3D 0,
> > +=09=09.sram_pdn_ack_bits =3D 0,
>=20
> Those zero values can be simply omitted (so just remove both sram_pdn_bit=
s,
> sram_pdn_ack_bits).
>=20
> Now, if there is no SRAM power setting, are you sure that the MD1 and CON=
N domains
> should really use the generic power sequence?

Conn.. I think so. It works fine here. Modem was correctly flagged by
sashiko. I will fix it in v2.

> That's a bit strange... and also, this SoC is modern enough that *may* ac=
tually
> enable the modem power domain through a secure call - are you sure that t=
here's
> no SMC for that?

mt6768 is kind of weird, it's not really modern, but they just keep
recycling it. Please take a look at DT series [1], which says that all
users must install custom TF-A (which has relaxed devapc) and U-Boot.
This is the best approach to avoid in-kernel hacks with 4.14-era TF-A
on these devices.

[1] https://lore.kernel.org/linux-mediatek/20261126-6768-init-v1-0-abc364a2=
447e@protonmail.com/=20

Best regards,
Roman

