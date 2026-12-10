Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219C7606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 13:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B63O+T8Z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivC0HIz6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aipfBDzU2a1/zm//R5gpJrVyPpfxyp2WW5vpZnIchuA=; b=B63O+T8ZeNckG+
	TrdAl90EGyJCSiCVeKIsegxzfHazUcefsNALIni58rY6UG//BXZrPek2sGGVSJIL99FM6/NykUVS4
	3uohGZ90IanJAIuaaV77W1PPQVHQkInSKHKEXvfQnddPa8eYuJ892MgnkQ4xCJaT0cJM6Rc1fWWGB
	409pQUj/qb3/P2F3eHiSz88MKaxLYkNXPGz/YpDeXOv6TEhU0s+soPO669qq5BnXR3xlgSBF7oziR
	G7uAO95Gm2+f20PISBIat278tZSsyHIiQZmMZTYTj3Gb7Fj1M1vAlkjFA8NyE7v1yjhk4W5KUmspB
	BmF8r1QT4RdswzkogIqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeA1-0000000FF57-3DY4;
	Thu, 10 Dec 2026 13:26:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeA0-0000000FF4o-2G6E
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 13:26:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC6CE42D6D
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 13:26:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13931F0092B
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 13:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909171;
	bh=aipfBDzU2a1/zm//R5gpJrVyPpfxyp2WW5vpZnIchuA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ivC0HIz6QsgQ6RZQELoL7gotrZCm9AqXouGAA67yDTrat0m6UIddjT3SzwDxEbcyX
	 bn5V/jTXYyZ1mMZ1/NcuLn57y3cSfZRb2GE5DrAX8bo4Q9e6e1YiKVPENqXv5X3uGW
	 i9XnQPrvsc1/+L6xisz+suy56aam2YlV+taTd57pka9Mz8vXEdC0/yHOtc6c5fRsDV
	 YQ3cOgj3bvwO72RmExZau3jXNTEQjlC4JjQ4N40aadc58C/ItnM56aNEOJDrRf9RJG
	 MF3Kd9BdBQUFi/PSqlMbQdVcuZml3S+TnrjKY8L9mhM2SguEPGFfHyVXfMnJc2MVmE
	 SKtM50nXwL3oA==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so445686e87.3
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 05:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHR0dAoQm8/h2vPD/2Lw+9cXo/0PxJ8gkm06w2EjKuBZ/8CG+ziM4MaunX+ixbgdb7rUSsfJjCrXhZnS83/wQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGIInKmXvDVQ4fWMf1CXlAlNE2H59MFoKH7aX0s/4E7YDWjDS3F
	Ee5z0nazDcnjhg1TpSp6KpoJDd9nbxBNkfEpXCqR57iSf1ihhGZlA0D53+VtRpu6MjmDIq0x1+U
	mULDwnLmYYm9EEgN13IwF9wBhAxnA9kc=
X-Received: by 2002:a05:6512:3e08:b0:5c1:53b5:92c9 with SMTP id
 2adb3069b0e04-5c3b4ba7beamr1739665e87.12.1796909170649; Thu, 10 Dec 2026
 05:26:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:25:57 +0100
X-Gmail-Original-Message-ID: <CAD++jLmPLvJ6s8zf3GmOYdnKNzE9AAwtApkQ06q_KAReqaegiA@mail.gmail.com>
X-Gm-Features: Aa3M54oAL36vW91Hje3IWa_YN17BIqwv_bn7wV_znITHbwDnX-VgFOybDBC3YS8
Message-ID: <CAD++jLmPLvJ6s8zf3GmOYdnKNzE9AAwtApkQ06q_KAReqaegiA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: airoha: fix parent IRQ vs gpiochip registration order
To: Vikrant Yadav <vikrantyadav4802@gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Patch applied.

Yours,
Linus Walleij

