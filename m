Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF04606A696
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 18:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EtdonO9Y;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=AlVp3Jhb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SVLSEXnlMw6fv0quU09HIGNeeQ3wLLMag4TurfFjB6I=; b=EtdonO9YKMbLEG991brKvCISf1
	Y4sgJUfx+KszZtp3bgBf0utua7kTjx5glcE9awWLusXtDjBjPYTDx0k3c9I6iCOyf+To8MLwDz9yG
	uxeuHaA8fawZbnW0MNjQYXonD00V8St+b8kDJP9+t3rzZ7h1mZYdY1JUZQKmn4bXyWOTA5pFpzCKj
	7sejO0kVgiX/vEDGBVPR/lHtW4a4CTr8NxkSXrdvua/PuS7UrEm+duX25QnVwOejoYyaBZx2peKjO
	rNvsd6qYlwvIPPUD2W8RfFSy1gmw+CSo4/7WpFyrbk8d5lM4lsi2LGnheWwfyzXw2vyjotgVdK62q
	Qvi5RAyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpOZ-0000000Ca7d-08mD;
	Wed, 02 Dec 2026 18:49:35 +0000
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpOV-0000000Ca6y-286t
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 18:49:33 +0000
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-55e18e70eb3so12638751cf.2
        for <linux-mediatek@lists.infradead.org>; Wed, 02 Dec 2026 10:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796237369; x=1796842169; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SVLSEXnlMw6fv0quU09HIGNeeQ3wLLMag4TurfFjB6I=;
        b=AlVp3Jhbz8uxpWDFxFMuJ0YmAVRt+IdG64DCHwxP7OO4NH4dmmijsmwtoQn5n0zuW2
         EA3+brBQG1KkzMx1FHvSSJJRsPw41Z0wvqhHLFTpKENAuCLAODITnHsli2dcij+71c13
         S7DoPcr7APtES1yWMvMBgeo0plmqVzxzgEbXaxtim+S94hj+ZdFGBe8aqOz09pYU1/D1
         nmckbgbG7W90OH6u3TUvSHxIJKnoQb0TRxVHVzzxpCzEg2dhae5UYnKrZplkYiPfXjFG
         ryLFA0vUNcqGF+dEZtuw1AlHhKzO4GkEYkJm/l5IIYD/OHeRfKGq+liJkdilmYP5wuDo
         YPgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237369; x=1796842169;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SVLSEXnlMw6fv0quU09HIGNeeQ3wLLMag4TurfFjB6I=;
        b=uMUvjUmW8dZ/XT+5a6ST8TlCNzqIY6eI17opk+2RdUTI8gjwZv2cj+UTX7Q+2FgBoY
         WgapLdhNwGhUdgxbD3CjCZ40RN4r7/jVizuUGV4Bps/PbcyWWBoHk8SyvviQ1BPLTemt
         NUA83b/NJ/hqi5SW6IGqgnED464Cz8aF1cPISu3/YAN/FcZ8V3zfQObOSvMe4hfwEMKV
         o9gS4t/n84Jfdi0MqGg2UeMbO9jG4rH1rSAExUp9RCp9iGL8o6gXfaDU1zBN+IMDs4Mz
         kQOipzWvn6mXjmcicHugFq3hZENqQQ2szosN4gZoli3CFsrIQnYReG4X3GE/MjVb/yWK
         oZng==
X-Forwarded-Encrypted: i=1; AL+hErGz9ANx0+/zFWBi5cNAHCCVvz7Y36gMgIbX8WyiUqG/q1p46IbxwmC15PvVUWhjGGgzrd1vlvT35XnZoujODQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/kyzZei+UWWh3uVK+WN9LtmiGmchJE3yvK0R+e7q78tNrJxMZC
	tlHUtxenXj/oCvvBIUuGBwww+nLVZBH1xvM4PBUGEcKSMAnm5k4NLWYPDGDSNJUB/Q==
X-Gm-Gg: AZFdTZfFLoeHwz57vmfc2n8MUjtdlnRJyfEK3l8Mz6oGHCb/5vAVguLgyZYWPkEUACI
	shBrBgRJ8vaK200EKmB4/DWN0XL4FD7VHJ2BlN8oe1OfmovxSofVmKchi9TuMLWg/9KiqNNKkU8
	ne/2y/eP2Eu5hFmdE0eS3XjmrbNNU0a3ODCzu2iX+vzdPaENRBux0alDrbStrdaogL4rraC82Xk
	G7NDqxYCPQaM4Pgddhq+lDtNeVZOiUrYTl+Tll4novphQ1ZFrfdSCW9/eDq7+VMNYtE/9A0tk5O
	MWWeOzlHdypt2aK7cJScGkZgDmRdBBjTc7O1JWkPMibX0xGWqCtrXyu9aBghm9bLqyfbo4FWoQD
	6jcJWMU8XFUZk/pqtbqnqUzSAHeiCExFklidqpbOGLbX5PO7W3DY2+aE+pwmHPT/ahr7UJzYci3
	h8BHyI6KkdBQmMVekQDl35uC33SK554z0NZqIDayX0/v1Y2mJI9vqsd9n7qaRycA+HApz50hXOg
	U3K/nCOELrzrVdfUGDBqg+CfKFHETDy+ltwCM/AfgNkZmlTQPbsoCGCUDHTjbQ/ZcYM3drBX/h4
	1zMjnV3DvgJar27YFVBijIQ722WohSuqismw/TZtNdibdUQEqqn/prBXOjOhbrYKx0IChN4=
X-Received: by 2002:a05:622a:90c:b0:55c:ec48:199d with SMTP id d75a77b69052e-55d76a904a4mr727550501cf.48.1796237369279;
        Wed, 02 Dec 2026 10:49:29 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm343829071cf.9.2026.12.02.10.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:49:28 -0800 (PST)
Date: Wed, 2 Dec 2026 13:49:26 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
Message-ID: <4d821b60-cc59-4a17-89fd-d9329c2b9384@rowland.harvard.edu>
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
 <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
 <8c827a28-e424-4a32-8c16-e8389c5c69ce@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <8c827a28-e424-4a32-8c16-e8389c5c69ce@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_104931_889314_BDFB5445 
X-CRM114-Status: GOOD (  36.88  )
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

On Tue, Dec 01, 2026 at 10:44:31PM -0600, Ryan Brue wrote:
> Hi Alan, thanks for the look.
> 
> On 11/30/26 12:18 PM, Alan Stern wrote:
> > This seems like a strange approach.
> > 
> > Yes, interrupts certainly should be disabled when the request's
> > completion routine is called.  But why explicitly disable bottom halves?
> > And besides, doesn't spin_lock_irqsave() disable bottom halves already?
> 
> Not in the sense that matters here. spin_lock_irqsave() turns interrupts
> off, but it leaves softirq_count() at zero, and mtu3_irq() is a threaded
> handler (no primary handler) since 13118959cb1a. So the completion runs in
> task context with interrupts off and neither hardirq_count() nor
> softirq_count() set. netif_rx() checks exactly those two counts, and when
> both are zero it does its own local_bh_disable()/local_bh_enable().
> local_bh_enable() with interrupts disabled is the WARN that 625dd9076e35
> intended to fix:
> 
>   WARNING: kernel/softirq.c:430 at __local_bh_enable_ip+0x17c/0x188
>     netif_rx
>     rx_complete [u_ether]
>     usb_gadget_giveback_request
>     mtu3_req_complete
>     ...
>     mtu3_irq
>     irq_thread_fn

I'm confused.  At the start of __local_bh_enable_ip() in 7.4-rc3 I see:

	WARN_ON_ONCE(in_hardirq());

and preempt.h defines in_hardirq() as:

#define in_hardirq()		(hardirq_count())

So the warning shouldn't fire, since hardirq_count() is zero.  Am I 
looking at the wrong warning?

(Logically the behavior you describe is inconsistent.  There's nothing 
wrong with disabling interrupts while in process context, and there's 
nothing wrong with disabling BHs while in process context with 
interrupts disabled, but then enabling BHs again provokes a warning?  
Even though it's merely restoring the state we entered earlier with no 
indication of a problem?)

Anyway, I see in the kerneldoc for netif_rx() that callers in process 
context must not disable interrupts.  Since u_ether's rx_complete() will 
run with interrupts disabled, we need to leave process context somewhere 
before netif_rx() is called.

> Disabling bottom halves explicitly, outside the irqsave, means netif_rx()
> sees softirq_count() set and leaves BH alone. The NET_RX softirq it raises
> then runs at our local_bh_enable(), after interrupts are back on.

> > Also, why should a networking gadget depend on some particular BH
> > setting when the completion routine runs?  Different UDC drivers will
> > behave in different ways, and the gadget driver has to work with all of
> > them.  The only real guarantee is the one stated in the API, namely,
> > that interrupts will be disabled.  If the gadget wants more, it has to
> > take the additional actions itself.  The UDC driver isn't responsible.
> > 
> > Alan Stern
> 
> I agree that the API only promises interrupts disabled, but I don't think
> u_ether can take those actions itself. Called with interrupts off from task
> context, it can't call netif_rx(), and it can't wrap the call in its own
> local_bh_disable()/local_bh_enable() either, because that hits the same
> assertion. It would have to defer the receive path to a work item or
> similar.

This seems like a huge oversight.  Or is it perhaps an unstated 
assumption in the kernel: Disabling interrupts implies that BHs are also 
disabled?  If that's so then mtu3_irq() shouldn't have to do anything 
special -- when it disables interrupts, BHs should be disabled right 
along with them.  Another symptom of an inconsistency?

Would holding an otherwise unused spinlock around the netif_rx() call in 
rx_complete() avoid the __local_bh_enable_ip() warning?

> The callbacks used to run in hardirq context, where all of this is fine.
> They stopped doing so when mtu3 moved to a threaded handler. For
> force-threaded handlers the IRQ core already brackets the handler with
> local_bh_disable()/local_bh_enable() (irq_forced_thread_fn()) for this
> reason. mtu3 threads its handler voluntarily, so it doesn't get that. dwc3
> had the same problem and fixed it the same way in the controller, in
> 84918a89d6ef ("usb: dwc3: gadget: Let the interrupt handler disable bottom
> halves."), which this follows.
> 
> Also, the BH part is already in mainline: 625dd9076e35 (in v7.4-rc5)
> switched mtu3_irq() to spin_lock_bh(). That made the callbacks run with
> interrupts enabled, which breaks the guarantee you quote: u_serial's console
> callback takes a lock that printk takes with spin_lock_irqsave() on the same
> CPU. This patch only restores interrupts-off and keeps the BH disabling.
> 
> If you'd rather see the gadget side changed instead, I can look at that, but
> mtu3 would still need this fix, since 625dd9076e35 breaks the
> interrupts-disabled guarantee on its own (my bad :|).

Yes, I agree some fix is needed.  It seems very odd that _all_ gadget 
completion handlers should be forced to run with BHs disabled merely 
because one particular gadget has this requirement.  There ought to be a 
way to do what we want without affecting other gadgets.  (The same goes 
for dwc3.)

Alan Stern

