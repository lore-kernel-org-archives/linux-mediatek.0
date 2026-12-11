Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91058606A327
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SVjQGkcs;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=b86gD71q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wd0dH6t/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=; b=SVjQGkcs7BQ05j
	g/8xuCblytIb64TZn0bhvCbTGL43GfC+HJcDZ5OSjfy2oDYUKxW2U+UcG3VCa+Uq4TdAXYpD4ki4G
	gQWh3Ezv9xWG9ljYlgQz2aeLOyZ3Olt4BemK6YhQcMAnvpLkzdlehkF2RSPx0qYw1S+5gRlP4zrqk
	CCK1Ekaa6UVfcmIQEsvRhbMKQYnwB4wPYhvBv2eRj4lgEgoLEbZNUI4BiXpafsvTHN+E+FXdPg+ef
	P42b5KIvy0kQugdqaFGAmvzxQKFLwHdw7TJYpy9oY2hy9CMPWR1ZZ6Vm81i1fGgO341oMZ95mEsXR
	tyexCNEVUq+qy4u4V0Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwpH-00000000D40-1GIY;
	Fri, 11 Dec 2026 09:22:03 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwpG-00000000D3K-0ryp
	for linux-mediatek@bombadil.infradead.org;
	Fri, 11 Dec 2026 09:22:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=; b=b86gD71qsLRCfkb1bhqzjiQCZ+
	ROYIXKfa4Nyy+BdPwiZ0AhD0Mh5E4owJpKvYMMl9ApFcuZBFXqmKMDmp1LeVoIeSwdX55F0XfVBCg
	OfFgb1LMc1v2fysmpnxGKyRPvKYWZCVOptZaR6MkWTTNAAlSecfX1fC16v1v/MsCYWDxtUmJcH/LW
	jxCYEhq9UvMErFwjNzdQm0WTAo05JBBslPwTmMDRM0Xcn+vtd/djL50stss8b/cqD1UjtJ6nz+uTw
	L4+C41bxIS8KldoqTmc77+s1D2jsIe944fDJ6bsJXuPOofqN1wRS0mBqd8boK7QusshhtT7CEgtta
	W2pZ7eww==;
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwpC-00000002Sps-374l
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 09:22:00 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so301298b3a.2
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 01:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980915; x=1797585715; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=;
        b=wd0dH6t/+Nnn1ExG1Jm/hfqKnNkUCRYUUciPdTP0o6gg9nxCoLj6zwnQlaO2un6+JH
         jD8h80yF9GwNu8rnX8lVHCS+mh9QVVvIp08MXyt4xaYwFbQGrrY1YhihWa2jSeAXIm6M
         FsuVpEUBkZogEtJA88nHQfJ8q+x4nluBe/HWqJ+Aa1wlhAeZIahY/B/mAL8xnJQRX2Ab
         /hjmP9xPKU2sKrjQwwvgpw0cPudEP9odOIBuwSrzZG4xmf6jsKQBMDQ/BQHHZgfqfFS8
         CIoQCo2oyvaBk5bbEPEIabyefEDognJLQAi3ZCxELR5zIdH4M+cW8aHFWM9+ffZ9Ioua
         iQyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980915; x=1797585715;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=;
        b=b5/KTFLsOvYA1wu46r8t8iZq9zugexK5gXnppv9F3VukIhxSb/67NllYkd3nYtUj/w
         MbEmVjiFxSjqYgTCjDCnWmZ+1F1F1IZQeJXwd5WxuD5Kn8kF3YkT/3Ax6X+DmqhIvZEk
         GgR6KlBvInuK7Nv6SB0wQVBBvQm5a8eobgXSbeINe+vllWWpZ/r0UfajPrfRZZeRXjS7
         S8Pda/3c0pvwaDIFmMG3uqPGEbkrmE9bPjIgB0khlUpDGffjpVZkiYZvLfLCr8fUwvwW
         MgDiiK1WjRz4L7pUFAKYT/Tsn97CARcJ0crOP3dd/NxFZyxQ83gy74OWiOsby22on0jw
         5WfA==
X-Forwarded-Encrypted: i=1; AL+hErGrOnuqlafFagN0BhS9b0B/Mg5kUus45MlKjOy9nHoWoPQA4CxTFeQc4w+hwle+J6hmb51uiyxFH+D9hiCF9Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGqFUVLnyFMjydY9ZQK5Nf5Y6NA2343rpm/JPOiweD07Azg7CnA
	e6QJ/EeV2J8z8rFYF8hMFRpYDgwtfUEM98vQ3q/gAV1cPFAcZYbIx8A0
X-Gm-Gg: AZFdTZfI9lnWPg3rHPzL9nYJj0SsSOrmXy/Upd2J7H3LI7x894718yWHHNu+mDTWTqQ
	Ch/y4g2mEfUJvBPD/ktYRibs2nxpKn7Kw+uD9zybyId5C22fUpO/pXJkSBSbWHsxBcZPuu7NVvz
	PQodcmEMwIThX5zL/uVyBFFcvKc6wttCzmze+azWHBIie0GzDpuRaDz0TTHfgVrdKDAJ1imPEK+
	9jSKWWAAJEm5rDOFQ+hXAmrYNwCXCd2jW+XsId/ymfBRSgbhlXlJSKh7Wh8gCC7uDFYsncEKSHQ
	QYsETonZJMVEtqtYmrwtGqyKzxoEPnFLPN/ZG1kr4podHNc/rOUdezDrJdfArxDvBmawx7SOrQs
	1JcSqbz1cwdB4yC78Lu/CDK2whe/G+DOpugvtEVmfHiEGg5widUxaQmzW26FxZhOEGIQp6oOd4Z
	s5LAUkYT1aN+MuiwNqw5T7ZmN36HMOay2Fr7reAv1KkuhdPTquLf9/arHW8iyKE/HmmTEpF6mP3
	6CMLOBzwTgtq9raPrrIOeABBvmr6KOCiwfvbyO3B1U4bDLRi4f/QrHODps/+qm0bvXz/0ouQTgS
	p36uvQknqNrCVGfDe794HOEfCzW87nSmEorG
X-Received: by 2002:a05:6a00:4b4a:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8e7c8862644mr2505607b3a.56.1796980915094;
        Fri, 11 Dec 2026 01:21:55 -0800 (PST)
Received: from [192.168.33.222] ([2001:19f0:ac01:8bd:5400:4ff:fe0f:a5ed])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e8be0859casm124240b3a.27.2026.12.11.01.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:21:54 -0800 (PST)
Message-ID: <9faf4fea-acce-4fb0-b8d7-03f11c6901c3@gmail.com>
Date: Fri, 11 Dec 2026 17:21:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 3/3] net: airoha: npu: release PPE statistics mapping
 on deinit
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
References: <20261211014852.2956651-1-yyh94306@gmail.com>
 <20261211014852.2956651-4-yyh94306@gmail.com> <axu5cMW6a1Hm2N8n@lore-desk>
From: yyh94306@gmail.com
In-Reply-To: <axu5cMW6a1Hm2N8n@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092159_277422_F08ECA39 
X-CRM114-Status: GOOD (  15.57  )
X-Spam-Score: 0.1 (/)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

That ordering holds when unbinding the NPU supplier itself (since the
device link unbinds airoha-eth first, and then npu->dev releases its
devres).

However, airoha-eth and airoha-npu are separate platform drivers/modules
and airoha-eth implements .remove = airoha_remove(). If only airoha-eth
is unbound/rebound (or rmmod/modprobe'd) while airoha-npu remains bound
(for example, when NPU is built-in or still loaded/shared with WLAN):

1. airoha_remove() -> airoha_ppe_deinit() -> airoha_npu_ppe_deinit()
    runs and drops the NPU reference via airoha_npu_put(), but npu->dev
    stays bound, so devres_release_all(npu->dev) does not run.
2. On the next airoha-eth bind + TC flowtable offload setup (on EN7581
    with CONFIG_NET_AIROHA_FLOW_STATS), airoha_npu_ppe_stats_setup()
    calls devm_ioremap(npu->dev, ...) again and overwrites npu->stats,
    leaking the previous mapping and devres entry on npu->dev until the
    NPU device eventually detaches.

Calling devm_iounmap(npu->dev, npu->stats) and clearing npu->stats in
airoha_npu_ppe_deinit() balances the mapping lifetime for consumer-only
unbind/rebind as well, while remaining safe on supplier unbind because
devm_iounmap() removes the devres entry before devres_release_all() runs
on npu->dev.

Best regards,
Yanghan Ye

在 2026/12/11 16:50, Lorenzo Bianconi 写道:
>> airoha_npu_ppe_stats_setup() maps the NPU PPE flow-statistics region
>> with devm_ioremap() on npu->dev and stores the pointer in npu->stats,
>> but airoha_npu_ppe_deinit() never unmaps it. Because the mapping is
>> tied to npu->dev, tearing down and reprobing Ethernet while the NPU
>> supplier stays bound leaves the old mapping behind.
>>
>> In airoha_ppe_deinit(), callers already clear eth->npu and wait for RCU
>> readers before invoking airoha_npu_ppe_deinit(). Release npu->stats
>> with devm_iounmap() and clear the pointer at the start of
>> airoha_npu_ppe_deinit() before mailbox allocation can fail.
>>
>> Fixes: b81e0f2b58be ("net: airoha: Add FLOW_CLS_STATS callback support")
>> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
> I guess this is not necessary since the mapping will be released during npu
> device unloading and airoha_npu_ppe_deinit() runs just before it, right?
>
> Regards,
> Lorenzo
>
>> ---
>>   drivers/net/ethernet/airoha/airoha_npu.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
>> index 2aea420bc..c3dd252b8 100644
>> --- a/drivers/net/ethernet/airoha/airoha_npu.c
>> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
>> @@ -357,6 +357,11 @@ static int airoha_npu_ppe_deinit(struct airoha_npu *npu)
>>   	struct ppe_mbox_data *ppe_data;
>>   	int err;
>>   
>> +	if (npu->stats) {
>> +		devm_iounmap(npu->dev, npu->stats);
>> +		npu->stats = NULL;
>> +	}
>> +
>>   	ppe_data = kzalloc_obj(*ppe_data);
>>   	if (!ppe_data)
>>   		return -ENOMEM;
>> -- 
>> 2.43.0
>>

