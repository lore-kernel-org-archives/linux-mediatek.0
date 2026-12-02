Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5E8606A32E
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 07:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0w4VicwV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xQ4gw5S0xc596dh94Hn4Asz05tJgTdIsF8hutUe0bXU=; b=0w4VicwV9O3YlH
	NYDuB1ZF6USCFb2GRTvO1Yszbbyghd2b6vjkLeUomrwlmaVoO4uofO8xJEoT09KNgp34dsEuxBUVP
	mAXFig4MlDxmKD51tsL2XOIozUd/e6/uaoslZlt+7qsBtSl5Hf3ltrzNG1RSk56/SLDnhDI+R3Jtw
	6zNr4sy0cj5KzS4TO24IM5I5Gb+2sCeOeNGp3Mj0zS8N7dJCJVbr7A6ISOG9EUlB95jpgzXDzTtHj
	NPw56/uJNqsybD8T7tUuKWEz33pxGGV2fOLaTIf3R0KUujkIo5dxuz1ujAWjNx3Yi5DSKYGfFFi+W
	Qce/B2UNPmaL/KPUZbzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYejx-0000000AVLJ-1V5D;
	Wed, 02 Dec 2026 07:26:57 +0000
Received: from nbd.name ([46.4.11.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeju-0000000AVJS-2KIz
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 07:26:56 +0000
Received: from [2a04:4540:1404:c8fc:997d:7823:eba1:4f5c]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYejo-00B94z-0r;
	Wed, 02 Dec 2026 08:26:48 +0100
Message-ID: <660a180e-2aed-4b32-ab99-7b17b2e2de35@phrozen.org>
Date: Wed, 2 Dec 2026 08:26:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pinctrl: airoha: fix parent IRQ vs gpiochip registration
 order
To: Linus Walleij <linusw@kernel.org>,
 Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: lorenzo@kernel.org, angelogioacchino.delregno@collabora.com,
 benjamin.larsson@genexis.eu, linux-mediatek@lists.infradead.org,
 linux-gpio@vger.kernel.org
References: <20261201145624.30092-1-vikrantyadav4802@gmail.com>
 <CAD++jLmnj7Wbc8ABpBVKm=H+a6cUDm+gsDcqfs=VfVkgsBMcBQ@mail.gmail.com>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <CAD++jLmnj7Wbc8ABpBVKm=H+a6cUDm+gsDcqfs=VfVkgsBMcBQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_232654_976054_D3BDD7CA 
X-CRM114-Status: UNSURE (   7.04  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 01.12.26 23:26, Linus Walleij wrote:
>> Register the gpiochip first and request the parent IRQ afterwards, so
>> the IRQ is freed before the domain is removed.
>>
>> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
>> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
> 
> Looping in John on this one too.
> 
The new order is right. One nit on the description: after
gpiochip_remove() the domain pointer is not NULL but stale, as
irq_domain_remove() frees it and gpiolib does not clear the pointer.
The NULL case is the probe side, where the handler could run before
the gpiochip was added. This patch fixes both.

Reviewed-by: John Crispin <john@phrozen.org>

