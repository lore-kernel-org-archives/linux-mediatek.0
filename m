Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F884606A332
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PmoE4ReJ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LRLSpdYv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OiaI+YrN9IpNSsBCYFWKOEsDUBa8gvKhqz3aLMItoQ4=; b=PmoE4ReJZE1LMX
	a8gZ0hdGV74p5OfLk78YdeNw/7z+SoHQk7ILxuXsBzC5AEtEnUL7L8SOJKwNDixBFPOb6d364V9Ub
	5pLEYJwpA9LI7sCOOQfJzQvZ9vtes8rNN0lt9wNccjORsPh4957/QWGBMMT6O3rm6RCgT0EKk0mi/
	a9ksNzVKb4UOnj5FtZIKn+AW686u48yZ82/tGbw1To7q/G1fXcbyp0niEA73FYUb4NDDdjZF4mnI2
	XCQShCpXCoN8TwDAB8TFnkz5PKWJpwcyhPE8Mpl7NWb1ytVQ5x0EKUyiuWXyvuNCLej3D0PLgW3MV
	xcH/nBKc6tzLoP3YDA+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc5W-00000007vtY-0wal;
	Mon, 21 Dec 2026 12:01:58 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc5S-00000007vsf-2uHy;
	Mon, 21 Dec 2026 12:01:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797854512;
	bh=opSzoCrxf8iP4/NVN5XRIibIzDsY9k29enOVeV5SiGY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LRLSpdYvVl7BN1tNNAEMkhjQucU6ABvQ6EN/gUGuZD+tR8Hgc0eA/9OlqhvK1Ohrr
	 ZloKUgineP3xFZZQtZ3bWa6/5nwRx/jgVQUowyLTz47ZK4wEQNaa2rCctLjpA3eYpy
	 Tf739FdCJxla+JOo/RdGlBoyq050/oFBcJEBDMVRQ+1wxwFYCti7dym+j1C1Jt1YII
	 TjVms5g6Vz/MmWzwy+5/gCWPaXP1DbNoaZTb5jcWDnVmruKynbg/PN3/FWBakOnBwg
	 Dc8ZZyE/5WHDhSccafFTLh6o4BPe/ZJPBVUvqCafIsgnCaAZXAsCvIif1cQHumKxG3
	 ctI8lSKBhRFcA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CDE9D17E034F;
	Mon, 21 Dec 2026 13:01:51 +0100 (CET)
Message-ID: <78485f6b-4af9-4205-8a2c-9a5d29cc6c68@collabora.com>
Date: Mon, 21 Dec 2026 13:01:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
To: Roman Vivchar <rva333@protonmail.com>, venkat.yadlapati@yahoo.com
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>,
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 phone-devel@vger.kernel.org
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
 <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
 <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_040154_885782_AF8B432E 
X-CRM114-Status: GOOD (  14.83  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 10:17, Roman Vivchar wrote:
> On Sunday, December 13th, 2026 at 10:36 AM, Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
> 
>> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>>
>> On the OnePlus Pad (MT6983), VBUS isn't wired to the controller: the
>> MT6375 PMIC senses it, and its Type-C port controller reports the
>> attachment through the USB role switch. Without VBUS, the device MAC
>> never sees a session, and leaving it in device mode while nothing is
>> attached keeps the controller and its PHY powered.
>>
>> With mediatek,force-vbus, force VBUS valid in the device MAC while it
>> works as a device, and start or stop the gadget session on the role
>> switch requests instead: USB_ROLE_NONE now really stops the device
>> controller, after the gadget driver has finished its disconnect, which
>> it may need the controller for. The role switch callback does this
>> synchronously, so TCPM can't use the connector again before the gadget
>> is detached, and the role starts as NONE until TCPM reports an
>> attachment.
> 
> This is the wrong layer to handle this. Nearly every mediatek mobile SoC
> since early mt67xx (and even some mt65xx!) has this exact issue, including
> many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
> properly.
> 
> This should be handled at the PHY level instead. Take a look at the T-PHY
> draft [1] and check if XSPHY has similar way to force role.
> 
> [1] https://github.com/mt6768-mainline/linux/commit/3ebfa3c6feb97a45716a095a80b69191f8c9f55c
> 
Roman, you got it mostly right - and I can confirm that the mediatek,force-vbus
property is a hack for making right the multiple wrongs in the downstream kernel.

Fun story: during bringup of some platform, we also had this hack to get USB to
actually work as early as possible (because USB is a nice commodity to have),
but then - of course - we removed it in favor of doing things properly ;-)

Cheers,
Angelo

