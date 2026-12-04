Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D57A606A692
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 19:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Zf0Ad8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7WJyF5YjZ44ffh7VuQjmuR6S0QjuLaEu27o35eRYW2o=; b=0Zf0Ad8kdZ/YcD
	3XUyk8Uecjxdmh2b7qerJ4cibW9gyIB0KRSFPdVq6lvkr4dAmhIna5wNDvmwV9OV7mMTalDBdXbc3
	zatHbR6ZJcTea+P27BkJ85ZBUMrxL30kzZmFbtl373wJL8qO9cAc9cY5g0KaYMgTubmbP1rHZU5pv
	PurKB4gRAUnwDT3Ipt52Mz2gNCbh7aWXmHIFFjz8Hg96h13Ild4KLk2kqC9usZaijQS9RHuUMiNJi
	w5uFjDUDwcMwMyJoIxfONWCna1xX6L+R4ZHGh8b+/mmR8nCg5oaFv67sBz9kCG69UfIX/rfMw4mQN
	0F5nvw9qQg7MAHVbOPyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZBi-00000001KdJ-3a4t;
	Fri, 04 Dec 2026 19:43:22 +0000
Received: from nbd.name ([46.4.11.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZBa-00000001KZA-3dEE
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 19:43:21 +0000
Received: from [2a04:4540:1400:b6fc:d47b:9d03:18f3:eea3]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xZZBX-00CjxZ-00;
	Fri, 04 Dec 2026 20:43:11 +0100
Message-ID: <02e18efb-3579-49f0-9277-77f9f3977c2f@phrozen.org>
Date: Fri, 4 Dec 2026 20:43:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] mfd: add Airoha GPIO system controller driver
To: Lee Jones <lee@kernel.org>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@kernel.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Christian Marangi <ansuelsmth@gmail.com>,
 devicetree@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-pwm@vger.kernel.org, mfd@lists.linux.dev, Rajeev.kumar@airoha.com,
 upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
References: <20261201194434.3132187-1-john@phrozen.org>
 <20261201194434.3132187-3-john@phrozen.org> <axErH3IMK3iNrQt9@monoceros>
 <20261203161833.GL98551@kernel.org>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <20261203161833.GL98551@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_114320_577523_8D3932ED 
X-CRM114-Status: UNSURE (   9.78  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 03.12.26 17:18, Lee Jones wrote:
> On Thu, 03 Dec 2026, Uwe Kleine-König wrote:
> 
>> Hello,
>>
>> On Tue, Dec 01, 2026 at 08:44:33PM +0100, John Crispin wrote:
>>> +#include <linux/array_size.h>
>>> +#include <linux/mfd/core.h>
>>> +#include <linux/mod_devicetable.h>
>>> +#include <linux/module.h>
>>> +#include <linux/platform_device.h>
>>
>> Please don't include <linux/mod_devicetable.h>. I work on removing that
>> header and <linux/platform_device.h> already gives you of_devcie_id, so
>> you can just drop it without the need for a replacement.
> 
> Note that, for one reason or another, the original patch is not in my inbox.
> 


Odd, you were on To and the server took the mail for your address.
v2 is out now and has the patch again as 2/3:

https://lore.kernel.org/r/20261204193857.3801624-3-john@phrozen.org
	John

