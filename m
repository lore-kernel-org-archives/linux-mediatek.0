Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C939606A33E
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 09:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ao3Qxpkz;
	dkim=pass (1024-bit key) header.d=fhannenheim.net header.i=@fhannenheim.net header.a=rsa-sha256 header.s=mail header.b=h5pVccmY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X0aRKjjfqgYIIXwprl2WzIXMPc5hCL0min2eJf6uGkk=; b=Ao3QxpkzVFOgcV
	/uLEk4E2HAcgrRj1/vaZqM/TnKt+cdjNVrQaXoAjeIaS5FU3CEyGDgTP+pOJPwDAV0vjU9QsfTju5
	KJbfHrAaAjxFPxO6cuLNy63SFAeG6jikCRUABbxZvEfDHyFRYlVUnEhM4uik6Ou7hK9ZhguJ5yxtM
	lmvEX0eePcuUeclDHyCsK79wXGuE7bEWi9YOOX5ej7Nbu8yv50b66Xpb1XZAqYnAwnzaIdlyBrI3k
	mdhAZ8x+KriFc2kyNSf1k3XhtuvgprKVpSVZycLNigOiuvnOt0utWdJ6OQVo/aeltOAZzrfWHbKeu
	89nA8UYmUKaug/89KS8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfsc-00000004QOz-3kHG;
	Sun, 13 Dec 2026 09:28:30 +0000
Received: from mail.fhannenheim.net ([2a01:4f8:1c1b:ae34::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfsZ-00000004QN9-1qc8;
	Sun, 13 Dec 2026 09:28:28 +0000
Message-ID: <36b643fc-a829-4c2a-a28d-335727d49e0a@fhannenheim.net>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fhannenheim.net;
	s=mail; t=1797154094;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=X0aRKjjfqgYIIXwprl2WzIXMPc5hCL0min2eJf6uGkk=;
	b=h5pVccmYYJFbwOhFd85Uc9eOK36JPpUszI+FJu/pqg9JLs8N4lwKTdblTMiucAyUp4qGDs
	9zMz1fO9LZvhxgePjJ5rVwvxLz/o+tvk4gysB3ldzBCbh32AEbBcGN3Q8V+O58AZXsGK6d
	BHfyP4LDy3DUH+K1X8wxGpPpMJWqWIU=
Date: Sun, 13 Dec 2026 10:28:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Frieder Hannenheim <git@fhannenheim.net>
Subject: Re: [PATCH 0/7] usb: mtu3, phy: xsphy: Add MT6983
To: venkat.yadlapati@yahoo.com, Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 phone-devel@vger.kernel.org
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
Content-Language: de-DE
In-Reply-To: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_012827_678200_FD53E729 
X-CRM114-Status: GOOD (  15.31  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.12.26 09:34, Venkat Yadlapati via B4 Relay wrote:
> USB for the MediaTek MT6983 (Dimensity 9000) on the OnePlus Pad: xHCI
> and MTU3 controllers, and the XS-PHY with a BC1.2 detection submode.
> The VBUS is sensed by the MT6375 Type-C controller, not by the MTU3, so
> add a way to have the VBUS sensed outside the controller, and a
> synchronous variant of usb_udc_vbus_handler() for it.
> 
> The BC1.2 submode is also used by the MT6375 Type-C driver, sent at the
> same time.
> 
> Tested on the OnePlus Pad in gadget mode (USB networking).
> 
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> Venkat Yadlapati (7):
>        dt-bindings: usb: mediatek: Add MT6983 xHCI and MTU3
>        dt-bindings: usb: mediatek,mtu3: Add mediatek,force-vbus
>        dt-bindings: phy: mediatek,xsphy: Add MT6983
>        phy: mediatek: xsphy: Add a BC1.2 detection submode
>        usb: gadget: udc: Add usb_udc_vbus_handler_sync()
>        usb: mtu3: Support VBUS sensed outside the controller
>        usb: mtu3: Set the USB2 PHY mode on role switches on MT6983
> 
>   .../devicetree/bindings/phy/mediatek,xsphy.yaml    |   1 +
>   .../devicetree/bindings/usb/mediatek,mtk-xhci.yaml |   1 +
>   .../devicetree/bindings/usb/mediatek,mtu3.yaml     |   6 ++
>   drivers/phy/mediatek/phy-mtk-xsphy.c               |  10 ++
>   drivers/usb/gadget/udc/core.c                      |  22 +++++
>   drivers/usb/mtu3/mtu3.h                            |   9 ++
>   drivers/usb/mtu3/mtu3_core.c                       |  23 +++--
>   drivers/usb/mtu3/mtu3_dr.c                         | 101 +++++++++++++++++----
>   drivers/usb/mtu3/mtu3_gadget.c                     |  35 ++++++-
>   drivers/usb/mtu3/mtu3_plat.c                       |  12 +++
>   include/linux/phy/phy.h                            |   3 +
>   include/linux/usb/gadget.h                         |   1 +
>   12 files changed, 197 insertions(+), 27 deletions(-)
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-usb-1306f9abcd4c
> 
> Best regards,
> --
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Please stop spamming the mailing list. You are sending too many patches 
to review them all. Pick one patchset and get that merged before the 
next one. You have sent 100+ patches at once. That is just way too much.

- Frieder

