Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A90A606A33E
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 10:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JhEMu50v;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zOM7xuP/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IX2IVU5cAyc5UR+kd4D9W0s60PbI5+RVTVLiypLOkJg=; b=JhEMu50vn8aRq4
	vm6Cg6BLuX8OGohpNXgFmYiBhxgtJVfIF+XcbuC3xN+nqqqelSAhQHk676tQImKjyjaqn6pQOxCtS
	bGNi6kILxhV2Z42f2sBZ7/+Oir6qTYnn017dgV4lUcQ/vcZQjGKjBJKwbl1yHkUtrGv/ppBvrfI3e
	gHoiDHGUYgb6FALqQn6oM+3iZD6kH3L4ps858FQOWoqWZr825J8iA9+V5aqROlT6c0DsJEijX4lGi
	WaJ+Q8SJ4dQpDTBhnCyGOhJMFkw3t5AsqzJpKp92Gbg8hqfGY+12XFRYI4XYxFuRL9i61NRdW6HS8
	UYPPRG5ZUY8hGKNGtpyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUv3-00000001ypn-3dxz;
	Fri, 18 Dec 2026 10:10:33 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUuy-00000001yoF-3c8a
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 10:10:32 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 70546C072B8;
	Fri, 18 Dec 2026 10:10:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 76D266054E;
	Fri, 18 Dec 2026 10:10:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 87D9F103C1D10;
	Fri, 18 Dec 2026 11:10:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797588624; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IX2IVU5cAyc5UR+kd4D9W0s60PbI5+RVTVLiypLOkJg=;
	b=zOM7xuP/RlIKIgI6guCrE2HV7zawueUrSbp0r1OaEtPSASEhkv/+1oYMR5hpkBdwE9BC6R
	RdVvszd7qOCx6WsdcTzmcFFHAlHhurV/V74xmNoC8KXaMWVoiOrzPUOHJfA6k6kGRU58oE
	ibOSrqqrBnxBXMA2YYxRg+TeZzIAVH0JOTdGIZueCxhsmsc11A2zEGgPP6ZwmJ0xiBYf/S
	1D6htqiOkDrEj0OnNt2nXoViPCpW3YbBH0yJlg/oQVi6qv9SykwsbTyaMBmxBECJ0kDfOI
	Y+e8k+SJb8AL9LHAg73gju8MYU7glIx7cMrurtr2Ltps4OwIT9eLQDW1TOruvA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Mark Brown" <broonie@kernel.org>,  "Liang Yang"
 <liang.yang@amlogic.com>,  "Feng Chen" <feng.chen@amlogic.com>,  "Xianwei
 Zhao" <xianwei.zhao@amlogic.com>,  "Han Xu" <han.xu@nxp.com>,  "Conor
 Dooley" <conor.dooley@microchip.com>,  "Valentina Fernandez"
 <valentina.fernandezalanis@microchip.com>,  "Daire McNamara"
 <daire.mcnamara@microchip.com>,  "Haibo Chen" <haibo.chen@nxp.com>,  "Jyan
 Chou" <jyanchou@realtek.com>,  "Yu-Chun Lin" <eleanor.lin@realtek.com>,
  "Maxime Coquelin" <mcoquelin.stm32@gmail.com>,  "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>,  "Pratyush Yadav" <pratyush@kernel.org>,
  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Tudor
 Ambarus" <tudor.ambarus@linaro.org>,  "Steven Rostedt"
 <rostedt@goodmis.org>,  "Masami Hiramatsu" <mhiramat@kernel.org>,
  "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,  "Nicolas Ferre"
 <nicolas.ferre@microchip.com>,  "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>,  "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>,  "Matthias Brugger" <matthias.bgg@gmail.com>,
  "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
  "Yogesh Gaur" <yogeshgaur.83@gmail.com>,  "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  "Michal Simek" <michal.simek@amd.com>,  "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,  "Alvin Zhou"
 <alvinzhou@mxic.com.tw>,  "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
  <linux-spi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <linux-amlogic@lists.infradead.org>,  <imx@lists.linux.dev>,
  <linux-riscv@lists.infradead.org>,
  <linux-stm32@st-md-mailman.stormreply.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mtd@lists.infradead.org>,
  <linux-trace-kernel@vger.kernel.org>,
  <linux-mediatek@lists.infradead.org>,  <openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 10:56:53 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 11:10:06 +0100
Message-ID: <87ld5mc329.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021029_249990_003FE5F7 
X-CRM114-Status: GOOD (  20.51  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 at 10:56:53 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
>>> That being said, there is another angle to this: mode bits. At the
>>> moment, spi-nor just conflate both phases into the dummy phase,
>>> assuming they are only used for xip, which we don't support or ever
>>> intent to support. *But* the jedec standard says the controller
>>> shall tristate their output during dummy cycles, so they are not
>>> just wait states but also a turnaround time for bidirectional signal
>>> lines (so you don't have two drivers on one signal line). So if a
>>> controller will tristate it's output the (conflated) mode bits might
>>> sample as random values. Thus I think we must not conflate the mode
>>> cycles and the dummy cycles. During mode cycles the controller has
>>> to drive a known value on the bus; that is also what the standard
>>> says. If you prepare such a large series, I think it makes sense to
>>> then have both a ncycles for dummy and ncycles for the mode. For
>>> both, buswidth and dtr should be ignored. If I read the standard
>>> correct, it assumes the mode bit width follows the bit width of the
>>> address phase.
>>
>> There are no users of those mode bits, so I didn't plan to describe use
>> them. But if we ever have such a need, the conversion will be much
>> easier than today. I am also not aware of any mode bits in SPI NAND at
>> this stage.
>
> Even if there are no users of the mode bits, they actively has to be
> driven as either 0 or 1. While during the dummy cycles the IO lines
> has to be tristate. Yes, we probably don't do this today either -
> maybe some controllers do some magic - but that doesn't mean it is
> correct. Thus we need do distinguish between the dummy cycles and
> the mode cycles.

Yes, but maybe not now? I honestly don't think controllers today make
any use of it, because it is too easy to just turn the lines tristate
sometimes during the dummy phase. If we ever need this, we can add a
spi-mem capability 'mode-bits' and add a second field 'nmodes' next to
'ncycles' in the dummy structure and fill those fields based on SPI NOR
SFDP data.

But at this stage I would like to spare myself the need to think about
those other possible use cases. It's already quite complex to stop using
bytes, bus width and DTR information everywhere without breaking all
those controller drivers. Let's not extend this 70-patch series with a
feature nobody uses today?

Thanks,
Miqu=C3=A8l

