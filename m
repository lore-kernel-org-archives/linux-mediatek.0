Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E6C606A336
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Th4RF5xb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7c6IuTq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/7Q8ppot9XJSVERtNvY1gjco7rnLa3WTakY1ui5Z+tg=; b=Th4RF5xbsXRgoVkEUk0Rr8YYJ5
	ZF3eZHHF0TeswWlmY/jzznRwIE8Ty1Br9rlXimCBX7vi9qvfURcRsQkwzLRmb+CjK5gEeKFxdL4NG
	v8lZ+ffhdMOHd2v7pDAOJ84xT/USq4i5X6DjJHmkPextOoaFfI+HqgxspXWGficKw3AUM4ObVv2If
	qvuaFBzzPlLFC+aMODodWxgqQG/FJLCqXvD6Ogn4jczUAUOzTrDF8TipWrHom88/SfCAf1Lq7yFh1
	VWtreWXxbAJ8Hnj9upAYYQcqIw5gYxKZYsMvnbotKeeabYNCc+9pz1if7fsMNjjZE+LdWO6L9XtVX
	SVZK1jUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTMN-00000001c9A-2oys;
	Fri, 18 Dec 2026 08:30:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTMM-00000001c8O-0HUz;
	Fri, 18 Dec 2026 08:30:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60AAE412DC;
	Fri, 18 Dec 2026 08:30:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 629FE1F000DB;
	Fri, 18 Dec 2026 08:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582637;
	bh=/7Q8ppot9XJSVERtNvY1gjco7rnLa3WTakY1ui5Z+tg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D7c6IuTqWuy/THcC0pnQemH1m+4J/qqruy7ueHdc3MxVX1So2CtJx2l52nKZmjASJ
	 Obuq3K8ffJ0RKm8O0S/G/vmrNpMH2FE29a9+g1YCI0zKlv0rQOE/noevO8x+WZ/FRP
	 wzkOy/7CIMt1NjNthEybHklE3KPCBcSTSbuZ75aovZxLG3mYkrvWYEweg8ceVHN2rb
	 +J4CpbGuxzd9bWctsYfbw+0wvL4Wy+HDyq+nL6u8LN/MLedHHgwvScPSPSiT2s9FMw
	 LwG/9yO1pVmZC3x8KQGAj4PlA885vAJtkp4b4nJxogboD7MPmlVsGKETu0g+dl9cVO
	 AK1sR/P2IeVgA==
Date: Fri, 18 Dec 2026 09:30:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-phy@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 3/5] dt-bindings: phy: mediatek,xsphy: Add
 mediatek,force-vbus
Message-ID: <20261218-dynamic-salamander-of-current-3eddec@quoll>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>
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

On Sun, Dec 13, 2026 at 10:20:49PM +0530, Venkat Yadlapati wrote:
> The VBUS and ID inputs of a USB2 port aren't always wired: on the
> OnePlus Pad (MT6983), VBUS is only sensed by the MT6375 PMIC, whose

This belongs to the previous patch. Add complete device support in one
commit.

> Type-C port controller reports the attachment through the USB role
> switch, and ID isn't connected at all. The session signals of the port
> then have to come from the mode the PHY is set to.
> 
> Add a property for such ports. Whether the inputs are wired depends on
> the board, as the SoC still has VBUSVALID and IDDIG pin functions.

Best regards,
Krzysztof


