Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC62C606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fVhEXXZK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHwNVy/Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G8VnDS9cFPQi191o7ROZuhT6yS918zw8zceDDgZY7MQ=; b=fVhEXXZKfMAPRI
	LbenWoOfigSON+k+Jf61e5WSQusMLkr7pVo9t2fVdBaD0PO0ppsJLghgwKNNbGE69QF9zjRnnt2fP
	XisQZnKkB0g6QFWLw3CIXr4sTWeBl5eZQpa80L08JwbarFCR4p5wbfoAc7EM7AX0GuPkgk1MEqSlG
	QRNxnXcx+HEjcngoKw7SHEi1bUEoqkBdwT5NZHDCfa0iHnd/3FA7TJrAOx6CdkRCMjFK/pH4KbvYt
	5SLvsMO5EJk6oDQk3jmhRHwX38jyRx2CWcUyMBjVAzjXjphROu/NWu8oKAsYFVp7U+4hluySmlSrn
	nsc3YswQCdqLLPVvSnmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWJg-00000009YOW-2cQc;
	Tue, 01 Dec 2026 22:27:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWJf-00000009YOO-03P7
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 22:27:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 145CB612EA
	for <linux-mediatek@lists.infradead.org>; Tue,  1 Dec 2026 22:27:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B671F00897
	for <linux-mediatek@lists.infradead.org>; Tue,  1 Dec 2026 22:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164033;
	bh=G8VnDS9cFPQi191o7ROZuhT6yS918zw8zceDDgZY7MQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YHwNVy/Qq0DLV4d3dvICRfFNFx4agwSK/Z+/3isXxRvySPcKliIo49PXvFrx0wJnC
	 +Zs0Z0H/8V35++he+Rct04lBAMy80FQaXeJg9EhxpXRseKEkbl5MiCiYzEZqnApUoi
	 Mt7Qrra/0TqRT7tgiXI1Wsk1MPKEXsr7CBnwCVboaiST/GeuXkwjvGhfaFQByl2yMJ
	 oAVB8oALTiD64JxHb/ctFx59eB6G3GyoXeWCyY9tZGBEchNsVF9Qi1ksVFSb87FQfN
	 eH52yqQmQDFqFtxrwtCEk4ylVVV9U67ldh2LS6UAjiwIOGS4poBgtKH+X92Ck2VD/8
	 72OqtnjX2oINA==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so116761211fa.1
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 14:27:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHS53D2ma0zvdxQ38LbfDgT/UZYXmmOhENZibHL1MA7TXnDm2Sy+4aLlagLyiVChS5GVDmx8vHSzzDljnty7w==@lists.infradead.org
X-Gm-Message-State: APuU4Z/bcCj1Xu9gIKBAzsNqsreQW4o/cGcOuYy7fEvSaRtCMMcKVHvC
	GosbvuSwQso0v8X7jJdHEXQWCtqEORAkXDmf1xJcMcnQyqdDhZWVn2fsyyERzIhOekmvyksqfq8
	HmwyrXnVvUSkZ95wkKEx4zMApKAvTMFA=
X-Received: by 2002:a05:6512:239c:b0:5c0:6a:3fd5 with SMTP id
 2adb3069b0e04-5c1bc8a6694mr10242929e87.22.1796164032615; Tue, 01 Dec 2026
 14:27:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:26:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLmnj7Wbc8ABpBVKm=H+a6cUDm+gsDcqfs=VfVkgsBMcBQ@mail.gmail.com>
X-Gm-Features: Aa3M54rkyO685QApb1clhwCBJ47SXMDkJnGvE5IiDrmk6uOql2BfLKgt0ogKpIw
Message-ID: <CAD++jLmnj7Wbc8ABpBVKm=H+a6cUDm+gsDcqfs=VfVkgsBMcBQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: airoha: fix parent IRQ vs gpiochip registration order
To: Vikrant Yadav <vikrantyadav4802@gmail.com>, John Crispin <john@phrozen.org>
Cc: lorenzo@kernel.org, angelogioacchino.delregno@collabora.com, 
	benjamin.larsson@genexis.eu, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org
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

On Tue, Dec 1, 2026 at 3:56=E2=80=AFPM Vikrant Yadav <vikrantyadav4802@gmai=
l.com> wrote:

> The parent IRQ was requested before devm_gpiochip_add_data(). devm
> releases resources in reverse order, so on unbind gpiochip_remove()
> tore down the IRQ domain while the (shared) parent IRQ handler was
> still registered. A late interrupt could then call
> generic_handle_domain_irq() with a NULL domain.
>
> Register the gpiochip first and request the parent IRQ afterwards, so
> the IRQ is freed before the domain is removed.
>
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>

Looping in John on this one too.

Yours,
Linus Walleij

