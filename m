Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7EA606A320
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 18:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PLcHYqWd;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=reuAe/r6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=; b=PLcHYqWdSArLtpHnL8ZVHHjHnX
	+zdu+CE4awtSC43leO1H/aYQI32qBBbcD3NQpwlh2rmtl8CqFYULH2FwjUnNW/yfOUGMoB7TVCezV
	rQiGyQpxTxuC4vADQ7DaWSr9Dq7MAPE5mGv7oiyMjBNBZVg4ly2sl9r9e8TiHmT7mPv50FqWkNLhj
	hY8/fBqW4zKF2X9fHMzpd088PiC2uPiGZkxBjiLZKfvYPxGbvUIzv2e+D/k+X7Y+OPbZACW2AeZWH
	ms/YLRs3XG2G7BtXrTzfpCv+1cLxCrkAo+djJ8DMVt39TZWtJ2pitaTxwKoCYAYM44BipHdlgIs5z
	Cq2mxaHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5xt-00000005aWA-2ElS;
	Mon, 30 Nov 2026 18:19:01 +0000
Received: from mail-vs1-xe2c.google.com ([2607:f8b0:4864:20::e2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5xo-00000005aVF-1jqx
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 18:19:00 +0000
Received: by mail-vs1-xe2c.google.com with SMTP id ada2fe7eead31-74ab99038afso6966163137.3
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 10:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796062735; x=1796667535; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
        b=reuAe/r6Spd1yUpoigmvtXUaKtr8Y5XgwZr74EB1+viNxC+b9KP8v+08E7KYc0nieU
         4hy7rYK4pcYjzG6YIKTqpEIILHTWrG4nprNG3CsHxYzf3c5uU3Z5YcrInSqnfDaeXA+c
         MmR+Dus8F+oM52JO59MxkCKaz1iHY0pcLlzAyUDL11ddKY465sKRQzgUeAWsCUHCn7A8
         xUE+RyOS64R7ky6VB3JMSzGPVuCRgxPrr0yCXeJXtfsFrZ9KFJMi8oecdx5gSuS3lA8h
         4IcPFqhlYgFArIc47PJ8ch/zEm98msoHCSvhyZyEIYwxJC8sHd0SRHN5QeuoIKu/+9nV
         AiDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062735; x=1796667535;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
        b=wAuUa3sDsJ6b3luwRSP4K8dS1SsPxX2dS0MgZWyMOg0DvmJbK0e0dEdsgwSteufNMB
         +r7OSHaRQYshx9/PSIemPwhJ7A2NhTvExM1QgfUw8aHKfDcKtUoxYVz9OpLKjfk6XYq5
         NEkgMdis5cJ9NQJTyEablOm6hrFduRNQvHGnHycwrZQpb9SGk0H9vB/rl6NYwyeh/ueC
         GzFjqA2NAdSqFCKPX5EBsqZxhqY6+riKvqvgH2bli0Nvf9oTO8Q3FLCvn52ksk9mbQRm
         CbqI+rrhVrihZvUFZDIGaHiSHRxOmNjorNkMDqCp6YNKJ9GvB20MGmeRvgQ4VqgMtlUN
         afHQ==
X-Forwarded-Encrypted: i=1; AL+hErGl31u5lmvIBNWianZRdJcMkfxtT1pNBoyHSp/q6uwTd1gTAWpKTOX5tb/eIuRbLDq080y/oNHrrPLFbCG0Rg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9MJpQJQUiWCic0rzVux6dFrOZLRro7eBgW4xBIxnbLK5QBoQwc
	buK/7Np/WzVvw8QASFfj+FxWq2XR0BU3CpJplX2IVFpiTb73kCOFh+ytDg5I3iU3MQ==
X-Gm-Gg: AZFdTZf7Z2UWWhy3LADVWws9OqISzE04/m1YrjMuD/CjOP4k2XPXGEaoo/r4MgcjiIs
	NQgvOM4pOJlvtL0WKSQZipxnw1s6tKaRfDWERBFDOYY0fUY24/9uTPWxI5jjgFzKiCbfozWScwq
	+eL4A6H0GPjsC+ZNfCQxjKxP62T0BaiJEx/sqg2556P41hAW/aM+MZzYRILns1sKZvL7aE+kbw/
	+A079xv9FpD2ARPz5T7g6I7RTo+er/u/HU7jbrfIgHTF1W/oll7TMnrb+XmV7QcGlzn2o3OPyQp
	9rii3jZwKHrryQUXep4pt6jYmYeCbYkeFmnL2D9dzhL4l7igOtG8XkjnLKR5QK54JAPQmyq4RZB
	i3rBCvvPzkTw2i6fKWQmFKhaTu8f3P6OcPvmI6Zu8c0J+t1tSXppXSUT7jcgwTz1Vw4TAW1UT7L
	eecHYHCIXFJd6cxypO2vcit4uIFYrObPxB1PDSqS6q59NOlv8C+qiy4/6gy92ma50JjVdCY1x6x
	DcpcVRMY2wffkiD539o9R5Ws+d7nVJfv2iEscJZv2/9/BHEMiphIXX4HXSryhvvOI9k6IHQa4R/
	f0JgI7CCLxeHlXQYY9wJsgwsrEF92ShEJMtvpwL9u+q+pIcHdcj6LNUFIUPYUpCuDydZKmWUeo6
	kV7oMpvkvbuSBXMIuBQ==
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr22462589137.14.1796062734302;
        Mon, 30 Nov 2026 10:18:54 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921347a0b6bsm297000166d6.1.2026.11.30.10.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:18:53 -0800 (PST)
Date: Mon, 30 Nov 2026 13:18:52 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
Message-ID: <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_101856_792489_672C09D9 
X-CRM114-Status: GOOD (  15.13  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:48:56AM -0600, Ryan Brue wrote:
> Commit 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks
> with interrupts disabled") made the threaded mtu3_irq() take mtu->lock
> with spin_lock_bh(). mtu3_req_complete() drops the lock with a plain
> spin_unlock() around usb_gadget_giveback_request(), so the gadget
> function's completion callback now runs with interrupts enabled.
> 
> That breaks the gadget API, struct usb_request's @complete "will always
> be called with interrupts disabled". u_serial's console relies on it:
> gs_console_complete_out() takes cons->lock with spin_lock(), and
> gs_console_write() takes the same lock with spin_lock_irqsave() from
> printk, which can then interrupt the callback on the same CPU while it
> holds the lock.
> 
> Keep spin_lock_irqsave() in mtu3_irq() and disable bottom halves around
> it instead, as dwc3 does in commit 84918a89d6ef ("usb: dwc3: gadget: Let
> the interrupt handler disable bottom halves."). netif_rx() then finds
> softirqs disabled and leaves them alone, the completion callbacks run
> with interrupts disabled again, and the softirq netif_rx() raises runs
> at local_bh_enable(), once the lock is dropped and interrupts are on.

This seems like a strange approach.

Yes, interrupts certainly should be disabled when the request's 
completion routine is called.  But why explicitly disable bottom halves?  
And besides, doesn't spin_lock_irqsave() disable bottom halves already?

Also, why should a networking gadget depend on some particular BH 
setting when the completion routine runs?  Different UDC drivers will 
behave in different ways, and the gadget driver has to work with all of 
them.  The only real guarantee is the one stated in the API, namely, 
that interrupts will be disabled.  If the gadget wants more, it has to 
take the additional actions itself.  The UDC driver isn't responsible.

Alan Stern

