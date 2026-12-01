Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4362D606A320
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 18:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KqnyFMW0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q0dw0U4nkKkLC2tWra5NtymChEoxq/zBtCNMCGp/n0E=; b=KqnyFMW0of++TH
	PF3yunEI6+P7IaUwYj2Gkb//wZUJcLq2Rd0grguqUroHQDXFQyglf8f+hxu2/Ji/GF75sscwo71oo
	EipLzEI7+wp2oE7OHsG0YeRnA8MHIxV1l+fFGg97PG2QGDBCqPJ6CXFreCe6nNDrObXZIZ5QiZbAH
	EysQveeTRuBxE6+okgFKyjFkZSwOClLHpgwCN/cV5LL5fefS6xOeENLbGwMFH9Qtm9rhHe4BeCzOd
	xDbV/y31mu2Jmoz9EW5Wkm9fYPRlIHmSdR11o6aRxEdvhfZjE9rG3JP2aTiu49Ok+pEOx3UmsWZ4P
	pgrGxwEkjjoFeehM9Xmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSRl-000000093ND-469G;
	Tue, 01 Dec 2026 18:19:22 +0000
Received: from nbd.name ([46.4.11.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSRe-000000093KC-2Luv
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 18:19:19 +0000
Received: from [2a04:4540:1405:15fc:cc3f:79f4:87df:529]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYSRS-00Aqcz-2S;
	Tue, 01 Dec 2026 19:19:02 +0100
Message-ID: <4f821594-520e-48d6-b881-48f7cb4b8555@phrozen.org>
Date: Tue, 1 Dec 2026 19:19:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pinctrl: airoha: fix bias readback in
 airoha_pinconf_get()
To: Linus Walleij <linusw@kernel.org>,
 Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: lorenzo@kernel.org, linux-mediatek@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261023175710.19181-1-vikrantyadav4802@gmail.com>
 <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_101914_595078_DB72D02F 
X-CRM114-Status: GOOD (  10.20  )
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



On 30.11.26 22:25, Linus Walleij wrote:
> Hi Vikrankt,
> 
> On Fri, Oct 23, 2026 at 7:57 PM Vikrant Yadav
> <vikrantyadav4802@gmail.com> wrote:
> 
>> In airoha_pinconf_get(), the last branch of bias check
>> "else if (pull_up || pull_down)", has no check on the requested
>> parameter. It was meant to reject PIN_CONFIG_BIAS_DISABLE when a pull
>> is enabled, but it also runs for PIN_CONFIG_BIAS_PULL_UP and
>> PIN_CONFIG_BIAS_PULL_DOWN. When the pin really has that pull set, the
>> earlier PULL_UP/PULL_DOWN checks do not reject it, so the execution
>> reaches this branch, which returns -EINVAL. Reading back a pull-up or
>> pull-down therefore always fails.
>>
>> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
> 
> Patch applied, also looped in John if he has time to take a glance
> at it if something would be off.
> 
> Yours,
> Linus Walleij


Reviewed-by: John Crispin <john@phrozen.org>

