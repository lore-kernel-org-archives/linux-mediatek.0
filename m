Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82712606A336
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 22:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cbEQ2Hxo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8JDufVX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yZU7tq4FymITNoDT8hOLvlB9rbj4c3r5wn2U/qGbuFg=; b=cbEQ2Hxo2RQtWS
	dRysIDmwlMSfHyeA0V0O4/+2373m60lmbIrnvWigennklh65jYRP83C8RGLz5Q93faP6hRWrlayAj
	svQuyM9zvXSPpXGq7G3NybPP5BXxrnp7r0AG77V5p8+bRLh/yKUXoFUYnzfTNKliyUUFwRrKQ+teM
	cgGUlxwdplMpOnifFirPWYYJFPOPxWdLOPz74w5gPcsXCmVUg2xF9wl/DUhxUPUziDUW1MOvalx3K
	LAOLZyUCoOsfov8EaVFIKU/HP5yJUQ0DARsgFRCHDCyD2qM54B6NQwQX7FX6XY1WzMN0rgIDsCb+L
	sOJz+Y/V8l7RqUqWEK1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWAb-00000009Xbw-0XgJ;
	Tue, 01 Dec 2026 22:17:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWAZ-00000009Xbk-2FQm
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 22:17:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 198D145355
	for <linux-mediatek@lists.infradead.org>; Tue,  1 Dec 2026 22:17:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6A81F00919
	for <linux-mediatek@lists.infradead.org>; Tue,  1 Dec 2026 22:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163471;
	bh=yZU7tq4FymITNoDT8hOLvlB9rbj4c3r5wn2U/qGbuFg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=l8JDufVXCW5hugJJ8oD0UWRUg062ZgPPT7VySH9DvZDZZHJVaXbQVTNtYznillPfF
	 szI2n4l+p5xALKdz/KEh6C8ejO1AHqJoyYnQFX3kLGYkTXcItqULfyLqsrAwlOo5ht
	 FdALyeLzonFMKG7cQAEV1u4JKjXpWZjUD2B/5JCWzgo6tgNMvD1qT7D/fmxuHVDoSz
	 1FdJQ0nU7CcqgdfvrsmMRuVCIUmTP+cqUen8o/6lWTXqsJZmUpBzr7Sea/Mp2QgBv3
	 jvVKXjDj9oZeuHEx3nFuseqflckM5w4bn/XrlqjphueyhS/1Mr8J9PGf2uCYHAZh5c
	 gUcxynqbyns1A==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c26207ee6eso6604900e87.0
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 14:17:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGVMD09advE0khVSN6oCNJpNndgLDevHtYJ8+VuU9OEra2d4bqd8B2Ycn806tJMEcvVBdpK9qozWK/0SIckVw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9WWmWNPr1YSnX1cycxX2kyGLJLlwIJLttHAKcBsDvkg0XWG1SH
	dbd8/1A5vff9krB7jk9Anv20WRcdmrOkoKU0tPDRXEXPA8dHEx9rNaFMPZ6wlBZFWwtkpHDThVl
	1nO66Q1vgqLv0Uaespvgno6iss9ASLgc=
X-Received: by 2002:a05:6512:6687:20b0:5c1:53b5:92c9 with SMTP id
 2adb3069b0e04-5c1bc7d109fmr7541924e87.12.1796163469709; Tue, 01 Dec 2026
 14:17:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae> <20261201-s2p-asoc-bind-v1-4-2f9fb8031225@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-bind-v1-4-2f9fb8031225@mbzuai.ac.ae>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:17:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLkBoXZS6qBGHXQgixSMW0+SZajdYpfPp_nLF+z64V73MQ@mail.gmail.com>
X-Gm-Features: Aa3M54rcKAWdd9YRQ76VIOsHtGupJyeBjeAx8tKXzP3MCwMDvZK_5T97IDEDSgo
Message-ID: <CAD++jLkBoXZS6qBGHXQgixSMW0+SZajdYpfPp_nLF+z64V73MQ@mail.gmail.com>
Subject: Re: [PATCH 4/4] ASoC: ux500: Do not allocate the DMA data on every
 DAI probe
To: arina.kharlamova@mbzuai.ac.ae
Cc: Lars-Peter Clausen <lars@metafoo.de>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 8:12=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> ux500_msp_dai_of_probe() is the DAI probe callback and runs every
> time a sound card binds the MSP DAI. It allocates the playback and
> capture struct snd_dmaengine_dai_dma_data with devm_kzalloc_obj() on
> the MSP platform device, so the two allocations are released only
> when that device is unbound and every card bind adds two more.
>
> Keep the two structures in struct ux500_msp_i2s_drvdata, which lives
> as long as the platform device is bound, and only fill them in the
> DAI probe.
>
> Fixes: f382acbe163a ("ASoC: ux500: Store DMA data in the DAI differently =
in the pdata and DT case")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Looks reasonable:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

