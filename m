Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A01606A68A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OCo/nUxP;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LZrUWyCd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PM0eomboFuWuTD7hTFIsBvQJalD70OK8/a8M563edpg=; b=OCo/nUxPVNS6/K
	bEmvQFXzyHCfUHZBYySOVzD8eNNMWX0nVSMrrY51qbkltTYj8KbSbkgnNVQRFOV8NHaNDcLFsyZWv
	lgovjpHlXdopsx/ZbX3CsohOcuTGYwJBqFfzqbX+c+oJFr6UXEt7fgYSVO/dsMzM0E08MYvE4HKrY
	9HxuchaANOAmMdCAwGzlgQtycMx4PkNyiJwSnu/+LR3MzKuy3liox5eQoPpFZzrLQxHTeca2qv0tQ
	yL6FROHkSBZHkUJZEwfEYxR89zOWgJ1XiI4C6LuoJs9G9A8mReG51DFcysfZ/BT9nNoorCeGIT/O3
	POhpTKEKkA4zKJW4phEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd1o-00000008316-11vm;
	Mon, 21 Dec 2026 13:02:12 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd1l-00000008308-2CPY;
	Mon, 21 Dec 2026 13:02:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858127;
	bh=i0Ym/w043z3N8KCARRt6CMUJhbpUUGZybi6BtmUcMVk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LZrUWyCdB3lyTCcDMWTQXkA8JWfMAm8uJk5OJAl8ihx3UMd7G2D3vUI+ez2m+MlPr
	 G1offUE4x3JafBM/ryWi4nDGKR2I8uEVqrMVfZJxzeLRnWuMGVcpOSDwrwY9YIH+K4
	 /XQ6N0NBZz+smJKwnLWXWtrWRcicGA3csL7NmT/wdhEJtZVVFW/1iMqYRePYl8BA84
	 FHBxadL4g5G6vkp2IoBDXnNNwsCRqN2JPIO6Pyn0JVnog1Gw6doF0GrrMJtYlnJ8l5
	 S32q7hUuZ9AZLPRZc68pSubxx6z0TFQr/LsUyeZLBEjEYrZ87NGrpxs0f2qybW8knv
	 3rsBb0kZo6j7A==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 081A717E0E33;
	Mon, 21 Dec 2026 14:02:07 +0100 (CET)
Message-ID: <7039ba5e-7021-46a1-8546-5ab207a02fd8@collabora.com>
Date: Mon, 21 Dec 2026 14:02:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/8] watchdog: mediatek: add mt6768
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-6-abc364a2447e@protonmail.com>
 <c7fb410c-06b7-434f-8823-ff429f0d080d@collabora.com>
 <NMotS2Ysd0W5xktPFfXfoy-qWZpyv562Xr3y8NJ4K_nSolPFA_Z8t_pXi7_SeYKjo1O-B1m1VIVoORVeXePG4la6nD_Y-zYRXjJMYwuIzmg=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <NMotS2Ysd0W5xktPFfXfoy-qWZpyv562Xr3y8NJ4K_nSolPFA_Z8t_pXi7_SeYKjo1O-B1m1VIVoORVeXePG4la6nD_Y-zYRXjJMYwuIzmg=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050209_715917_2682631D 
X-CRM114-Status: GOOD (  11.87  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 13:27, Roman Vivchar wrote:
> On Monday, December 21st, 2026 at 2:11 PM, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
>>> From: Roman Vivchar <rva333@protonmail.com>
>>>
>>> Add support for mt6768 watchdog, which provides 12 software resets.
>>>
>>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>>
>> This commit and the watchdog bindings should go in a separate series.
>> Please split.
> 
> This commit depends on watchdog bindings. It already got applied in
> Guenter's tree, so if v2 is needed I will drop it.
> 
> Best regards,
> Roman


Ah I missed that mail. This is good then - you can ignore my comment :-)

