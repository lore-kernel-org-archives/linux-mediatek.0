Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5F0606A327
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 09:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=phhO72NO;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Z4SQkl0e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tCHRVmQOAJaXVP3PFbGNNIIuOTrmnnSYykHU9h12tj8=; b=phhO72NOn+l3tZ
	VAUoqmH5yZ8HvrL1tcbbxow4Fjj8c+nhI7P3TkrpxpqKlxuEUHqTcASc9P6FZ04HIdfDjWPHymt76
	u1aWBdPDyt+NcBfdRnyEX2glrGVqNfYQm6U0NmbejrlGdgLNA10CC2TMrCpwF9g+1J1UKTGsqk35g
	Kb0Md55lkHuzjj9vr7VLOYGmeapUAr2LY4LVmg7bhHZC/1oB/KqLUm25iwzzPEP7Eh2WfbMP1Oq1P
	TEXM+NdB0JNYaOI3khaIKdI34pfiGRvqE+05V4l+0SBr2LMsKuQlXGVO7EPtmoLzvoXBcGU3WboIN
	+XgQol8D8xNrOS0TdRnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfiO-00000004OvL-3O31;
	Sun, 13 Dec 2026 09:17:56 +0000
Received: from mail-24416.protonmail.ch ([109.224.244.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfiK-00000004OtH-1qBm;
	Sun, 13 Dec 2026 09:17:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797153467; x=1797412667;
	bh=tCHRVmQOAJaXVP3PFbGNNIIuOTrmnnSYykHU9h12tj8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Z4SQkl0eFUJZN9o4i1s8rnsqUewrFXuDlGO0ANeE/KOa5L6Q6KnZ/Xwwset7FBiy2
	 v142q8rIA+9YDFcJ0QVeJS0uEOmqtIpFCUh7+gnHK3bKySNv9Ca44O/hgGzJC2C3MG
	 q+10vdMecQmgNKSneBRh1zwnFjSKLKPqp8xuCwpRQRTyrT0RtNbiLicJcne9uOvJoQ
	 LOthUuf5KZQ2PLJxYD0PZpUQj1UTvpYq/AuJcYeR7sVs1h4ts8MaNOIL8MC2/fIFDf
	 8A2oa3xVOvzN9QsgmdmUxjjK5KKa7NilhKHmJwBKkDwY2Mwrk+XJ9DtExvxvGkKpC/
	 tMxs+xk1oqkFg==
Date: Sun, 13 Dec 2026 09:17:45 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
Message-ID: <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
In-Reply-To: <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com> <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 99639dd7a0d1507a5d893ab4262774c1bc37a41a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_011752_641056_6C20BFC5 
X-CRM114-Status: GOOD (  10.21  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, December 13th, 2026 at 10:36 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> On the OnePlus Pad (MT6983), VBUS isn't wired to the controller: the
> MT6375 PMIC senses it, and its Type-C port controller reports the
> attachment through the USB role switch. Without VBUS, the device MAC
> never sees a session, and leaving it in device mode while nothing is
> attached keeps the controller and its PHY powered.
>=20
> With mediatek,force-vbus, force VBUS valid in the device MAC while it
> works as a device, and start or stop the gadget session on the role
> switch requests instead: USB_ROLE_NONE now really stops the device
> controller, after the gadget driver has finished its disconnect, which
> it may need the controller for. The role switch callback does this
> synchronously, so TCPM can't use the connector again before the gadget
> is detached, and the role starts as NONE until TCPM reports an
> attachment.

This is the wrong layer to handle this. Nearly every mediatek mobile SoC
since early mt67xx (and even some mt65xx!) has this exact issue, including
many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
properly.

This should be handled at the PHY level instead. Take a look at the T-PHY
draft [1] and check if XSPHY has similar way to force role.

[1] https://github.com/mt6768-mainline/linux/commit/3ebfa3c6feb97a45716a095=
a80b69191f8c9f55c

Best regards,
Roman

