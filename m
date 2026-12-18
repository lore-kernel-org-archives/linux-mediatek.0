Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF78606A32E
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 09:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EQKFrrvV;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g35JONmm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JR9lRlol3RJvZschoMKK9n9MGkh5EaCjG9UuSS+K20I=; b=EQKFrrvVKY7uKt
	XBE5gcn+PM7vV7iZAu76wkHheKSBsl6XI2xMlcyJi+BuOL6b6/AF4R1KAaFZqATmGQN5wy7QqDlpi
	e771B/guEBVl97Y1sg44tO1Ib4yjuFzFiXtJJtY+D7XpdxP3hDOifnUCD5xXTpjNki3GZTHekzFjR
	MMkF5RB++FAYy7lpiNqC5bawF0gLY/2k55fL9j/54TegNfKqJfNh4TJfs9qqvUH1uNHFu2+t1GPod
	gPmHnj8fQcnIsC+oftWHXOvhomiYqoY10jDIuqkjU0qE0uY8+NorP6yXgr0e778SZ2PvFYnbP6gAX
	PjEYkKrtQV4HP8uZNeGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUEf-00000001nHW-2lNS;
	Fri, 18 Dec 2026 09:26:45 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUEc-00000001nFJ-0Mud;
	Fri, 18 Dec 2026 09:26:43 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 946BA4E41A14;
	Fri, 18 Dec 2026 09:26:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 51B2D6054E;
	Fri, 18 Dec 2026 09:26:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D761B103C11C5;
	Fri, 18 Dec 2026 10:26:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797585995; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JR9lRlol3RJvZschoMKK9n9MGkh5EaCjG9UuSS+K20I=;
	b=g35JONmmLGyVRNFG7gzcyzeNyJ3+VaCfSEXxk7YnlXM6krIUh3Fo0XvohKqS0lH05smTbM
	GBzzLITEpQSqiKMZC7BO85w+6qt2GVlHRD4mYitJBJCEIAozjS/XWlaPxmW4PzGszB6n0X
	mzLY/qBHzNLBbp7JRP3cAog29GnmVjNNCe8EK3xUWyGgUXC88rVvpu0Tw/o3nh4qLflYo0
	e6u2qCfi1Fg4W1HftdKHA7Cg42t1qBfz/omxYMrUbC9ieQDVh2KUbRlkbaTCTs7XGfCk/s
	pEheyKnckxIOjEqH/yQFqhWRvuDEWlkZ581/wBcKcyv1MfnC05AQcKxjaaviIA==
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
In-Reply-To: <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 10:16:36 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 10:26:18 +0100
Message-ID: <87qzffaqit.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_012642_261264_90B80B68 
X-CRM114-Status: GOOD (  23.02  )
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

Hi Michael,

On 18/12/2026 at 10:16:36 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Nov 27, 2026 at 3:22 PM CET, Miquel Raynal wrote:
>> SPI NOR SFDP data gives dummy cycles. SPI NAND devices express the dummy
>> phase using cycles as well. Those numbers are converted to bytes, then
>> passed to the spi and spi-mem controller drivers. A non-negligible
>> amount of those controller drivers convert bytes into cycles before
>> programming the registers.
>>
>> When the conversions are lossless, it is not a big deal, just time
>> spent. However these silent conversions sometimes hide bugs and
>> sometimes also prevent using certain chips/configurations, as recently
>> reported on Macronix 1-1-8 chips requiring 20 cycles. Not all
>> controllers can do that, but the ones that can, would anyway reject
>> those chips.
>
> Did you read the past discussion [1] about this? I'd like to re-ask
> the question if we need the dummy bus width and dtr properties at
> all. I'm still convinced you only need the number of (full!) clock
> cycles between the address and data phase. The standard says that
> the controller shall tristate it's outputs during these cycles. If
> I'm understanding your last reply here correct, you're about to go
> into that direction, right?

Yes that's exactly what I'm doing. Getting rid of dummy.nbytes,
dummy.buswidth and dummy.dtr. They will all be replaced by
dummy.ncycles. And that's why it's becoming such a big series: all
controller drivers are impacted. But I must say, I truly like the way it
looks, because it removes a lot of useless churns in most drivers.

> That being said, there is another angle to this: mode bits. At the
> moment, spi-nor just conflate both phases into the dummy phase,
> assuming they are only used for xip, which we don't support or ever
> intent to support. *But* the jedec standard says the controller
> shall tristate their output during dummy cycles, so they are not
> just wait states but also a turnaround time for bidirectional signal
> lines (so you don't have two drivers on one signal line). So if a
> controller will tristate it's output the (conflated) mode bits might
> sample as random values. Thus I think we must not conflate the mode
> cycles and the dummy cycles. During mode cycles the controller has
> to drive a known value on the bus; that is also what the standard
> says. If you prepare such a large series, I think it makes sense to
> then have both a ncycles for dummy and ncycles for the mode. For
> both, buswidth and dtr should be ignored. If I read the standard
> correct, it assumes the mode bit width follows the bit width of the
> address phase.

There are no users of those mode bits, so I didn't plan to describe use
them. But if we ever have such a need, the conversion will be much
easier than today. I am also not aware of any mode bits in SPI NAND at
this stage.

Cheers,
Miqu=C3=A8l

