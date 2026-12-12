Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BE9606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 02:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GPcW3zZa;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XsliFtE2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DJyHHGnmyI1QsgIUqY8YMbQkoUCimx354phr5AkdapI=; b=GPcW3zZaogOaxd
	b4i2BWqSGdKzydXxfWfHtH6ZJ5HGifyGa/vMMG2meRZ6x8ObykOCJs9oLQoHPLOy6nqtElIHoft0I
	zUYboN+zJz9rXwj14yoL8HMjGUooQ1Pfw4zi+Ghk4IeYQqzwCpLU9Bgz1/QoZFW2zz5n69zl3bnNb
	Oe2yXc+s6ktt6BVBuESsKWvMrI199xLHw1tYcuxXJkYvZrbrEGw1WUBe4FcHunZUKf+CUlAIa+HjV
	AfM/m1Mh+CnLX0SoBIOSrHPEbyqiXjLfpy+PxqIVwSP3wOK6bCMT7YroqgYZ5XCxu+0Z9YkDhFEQg
	XhLjA7wz0RkSo72LoOxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCXi-00000002Jzm-0idf;
	Sat, 12 Dec 2026 02:08:58 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCXe-00000002JzS-2Vf1
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 02:08:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=DJyHHGnmyI1QsgIUqY8YMbQkoUCimx354phr5AkdapI=;
	b=XsliFtE25/qspAH+nQpMSAZxzjw78947cVVzMHP8gnBMFKA7ME3STSrmyLADjX
	lN05b1wCWJcooZnVCbF6qb0/VqqzjlwGG2zBwGAmsmMqeJFtSCHJwt6hAPvvFWby
	wVN7TUPqDpsaCDYqwAXBBpUpfwU0n3BpLmiaJLOe0NtWY=
Message-ID: <7bf80154-437d-40c6-9460-8aec0988bdad@163.com>
Date: Sat, 12 Dec 2026 10:08:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/5] PCI: Use pcie_get_link_speed() in pci.c
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: bhelgaas@google.com, mani@kernel.org, lpieralisi@kernel.org,
 kwilczynski@kernel.org, thierry.reding@kernel.org, ryder.lee@mediatek.com,
 jonathanh@nvidia.com, robh@kernel.org, linux-pci@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>, linux-mediatek@lists.infradead.org,
 linux-tegra@vger.kernel.org
References: <20261112022405.1230200-1-18255117159@163.com>
 <20261112022405.1230200-2-18255117159@163.com>
 <0c4e7529-c658-f841-8967-d32252e83dc5@linux.intel.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <0c4e7529-c658-f841-8967-d32252e83dc5@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgDHLECPrBxrmorTLQ--.9668S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUUlkVUUUUU
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7A8w02scrI-quAAA3G
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_180855_143909_A3D927E0 
X-CRM114-Status: UNSURE (   6.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/12/26 18:25, Ilpo Järvinen wrote:
> On Thu, 12 Nov 2026, Hans Zhang wrote:
> 
>> Replace the to_pcie_link_speed() wrapper with pcie_get_link_speed() in
>> pcie_link_bandwidth_mbps() and pcie_bandwidth_available(), and remove
>> the now-unused wrapper.  pcie_get_link_speed() performs the same lookup
> 
> now unused
> 
> I suppose Bjorn can take care of that while applying so no need to send
> another version because of this alone.
> 
> Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
> 



Hello Bjorn,

May I ask gently, can this be included in v7.5-rc1?

Best regards,
Hans


