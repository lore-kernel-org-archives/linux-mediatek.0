Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF5B606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 13:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4dyABoDi;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=k6lS1vYB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jndgkp+4AfQrVKUNJLSeEcu4IoADRb3E+9i5DXoL6w8=; b=4dyABoDi8yyNhU
	W3B288rxdXH3YOFFbEpFNtE62ww3UTx7Q9qnN5kZpRLEzUMPF5ay04nYJo1yzK9NvPfMlnYvSoQxx
	KxVNdwe5oKksXXZj8e6n9zsBXyddorKdkiV8zYUBxAuJQgM7+TddI5jCpRpm+B/e4FlwRsg0CufOB
	yTKiotfeCru2TkiClx8gopfJFL5oTa14ricxaxBSl47Z+1heeCQL8Qgk7TKKZS30kpbiITy3HJUWV
	NcOnpxDQ3WzDG1ozHewu2VX2M0W7GbBaGPgWqEnUkZTOM6XCnu4Z5mTGor/xAFB7eEyzg0Y66iVjM
	H0sRjsKrIJIeLfKUH8GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd61k-00000007eyQ-2GOT;
	Mon, 14 Dec 2026 13:23:40 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd61h-00000007ewb-1mXD;
	Mon, 14 Dec 2026 13:23:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797254614;
	bh=ODm0NVDvaUr+OEUEQdO6yg0uKUYYFwbpsdW0bZPGyIQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=k6lS1vYB6yylV8mnHCfSErnDOA8PbJnyOtwVi/qGOTUO4ibNAGEQ1JgXTxxJZCOzd
	 UhCcGzW7D2cl+93mSQlDegjEo4SG5DmwW2Dtje5sRjopmazgI7mbP5LcZZb5dosrZf
	 iUB8egagXqHD112AVlOPdXyflMopYpVJkoPorMjdRLo5cKlbqvOdqGXw8ixkvmv3KA
	 PqSRwbd/PeOS3zZVWdkodiNBMEMp5CC9i7lXb0Hm2uYD7gtFquko8vRcOR10SEvKm4
	 xC24pVTn1aOwbRvo/H2MF1KQ/aInBwiPnLQBvMZIPNTvc2p3NVn88oXv/fjuEDx4IY
	 WVKK3ZRHyxbyg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 793AA17E034E;
	Mon, 14 Dec 2026 14:23:34 +0100 (CET)
Message-ID: <6acba2c1-bc83-4cdb-932a-fdcb2d2de2cb@collabora.com>
Date: Mon, 14 Dec 2026 14:23:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: (subset) [PATCH 0/3] MediaTek SPMI 2.0 PMIF fixes and
 improvements for RCS
To: Abel Vesa <abel.vesa@oss.qualcomm.com>, abelvesa@kernel.org
Cc: sboyd@kernel.org, matthias.bgg@gmail.com, nfraprado@collabora.com,
 gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 kernel@collabora.com
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
 <179724681408.601956.15794973031056793521.b4-ty@oss.qualcomm.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <179724681408.601956.15794973031056793521.b4-ty@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_052337_939309_9CB2D732 
X-CRM114-Status: GOOD (  10.99  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 12:18, Abel Vesa wrote:
> 
> On Thu, 10 Dec 2026 11:34:37 +0100, AngeloGioacchino Del Regno wrote:
>> This series performs a couple of fixes in the MediaTek SPMI 2.0
>> controller driver.
>>
>> Specifically, first of all, the bank register offset for the RCS
>> interrupt was incorrectly calculated and would miss two interrupt
>> bits (which never got fired in the tested platform - so that was
>> caught by proof-reading the driver while doing other changes) due
>> to a typo (7->8);
>>
>> [...]
> 
> Applied, thanks!
> 
> [2/3] spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler
>        commit: b05a50e2bd26eee7d30de307231ef5a80fb473e6
> [3/3] spmi: mtk-pmif: Set up the SWINF channel before adding the buses
>        commit: 234647ecc92cd6bea7588105ca1009ef1b2d82fc
> 
> I dropped 1/3, since Haipeng Lin sent the exact same fix two days
> earlier, with the correct Fixes tag:
> 
> https://lore.kernel.org/r/20261208-up-spmi-mtk-pmif-rcs-bank-v1-1-0ff46b780a18@gmail.com
> 
> The bit / 7 was introduced by ab1b3469fc28 ("spmi: mtk-pmif: Implement
> Request Capable Slave (RCS) interrupt"), not by the multi-bus support.
> 
> Also, 2/3 didn't apply cleanly on top of "spmi: mtk-pmif: retain
> controllers for removal", so I fixed up the context. Please double
> check the result.
> 

Abel, thanks for the context fixup, and more importantly thanks for the fast
action - anyway, I checked the result and seems to be all good.

Cheers!
Angelo

