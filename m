Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C06B606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 04:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V1PilyRo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nHlSko6U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBuKlEsP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=; b=V1PilyRoPq1234
	PeqDMZU0ucige9sYW5jQR6l+Z4zpfcDSye0jwZS8J4LWGdeh9m3mXIHpsel7wBJT3XOc+6uuWl0LN
	j3i7R7BvBcAv1QCe+bi1XI3IIxQe/gZOa73gkee3iBAbHN6gfOVpr7dOkpunV9tOt7Lrl0MgYsz12
	IVDXxZJejOA41Nc66nDZCBknupWiacbmltZqztL8EuECTDee4UALFRj6yJixerv3/0z/ZfjvIduZb
	kGViSs1gIpVAZ0u6dwvc01ppZboniDIestrg5rpeOLKb0WgdBdbLgDMnsexZrb8ym4BQ9u0DHKa4w
	UuNFRq+jvCsCQG91g/1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem9t-000000041wr-32ua;
	Sat, 19 Dec 2026 04:35:02 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem8R-000000041Q9-2UdR
	for linux-mediatek@bombadil.infradead.org;
	Sat, 19 Dec 2026 04:33:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=; b=nHlSko6Us8Quij59iHt1a+EC/C
	pmRxyPef8/sQDJGnE8j+gsWp0DCu+1jdpOB2Y/kwTGICYm16H/B1WWQ6qWY0zRP8u0GZ7oKzNotvR
	dCn4kzy0hNEFSbOWt3N10+qA2mEDGDAYoAfwizzexE2k4YBWJpPpNwEyOpwa7mHaRx69qxnCo14xK
	x3G0uEtiOaMk2sdB8LOpgANkIC6NIoHgBKW5Ti+4shkYYXEJ8eBkz96g3jXpWcen9Ruqj5Cyi0aVw
	bKGhEoP7u2amg8T5O/DhdPvnrOBwuA0K3d5M6609/ttK4YqRFLOk2ZJhIUoqAwsNkRaW8jy4iXrJh
	HltcRIkA==;
Received: from mail-oa1-x2f.google.com ([2001:4860:4864:20::2f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem8O-00000009EkX-1Zhm
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 04:33:30 +0000
Received: by mail-oa1-x2f.google.com with SMTP id 586e51a60fabf-50a3033c316so1618505fac.0
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 20:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654806; x=1798259606; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
        b=aBuKlEsP5u2h7BSl8Kp9Q4gEllBqXBjkpAk83L7xZv1f5dMXL8zj6WvCQjIP7jpNrf
         XCVUyVyw7KGxMqtvaVfR3gYVo4IgcT6doKcgxVqZjFHyrqo8TFC81c6MAE2lGfqb56we
         DgUqzMaq6N7EKlDPjltmAe1d9Fn+oS2q1Y7GFuCbTg7DaemuQEjWSWBbTLJJC89gyEWN
         rsKsZwbMIS8ilgpebaU1K/w7zOo4cR58MUGabub0o71jnKBKHyoVgaPQQ/JdpH7wqr1p
         KtW7Jzphy3LMCX5E8EnPVLLdW1SsDV6HznpxGGgwhm5ySe2L4V0NUSEOju7wOT0+JtXx
         rQZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654806; x=1798259606;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
        b=dkHb7/HEXxYgLXHBVTeVjHATb7y00Hyc9P7ZAGI/9UjqE08KIGz1aWFonEm+tSp/u9
         lx42Pi1oiIJKtVC8ly/wG11QpPGjwoSjJh/IrbuYmny/jnf/mB8GofRRZr5KolOuLLd1
         QfVvRlSWcQIQszvfntQskisTMgHKz2/qxGuFYlZzVG1xE0yhzm0BTB08dxaUiYDFDMoB
         kEKci/DWeYU7TDOJdWGWG6+p+tkxhbBkgMUi68fT0Y4rbtHJghRXfTkSRjZusUdwUXDU
         d6ldDIj3KWGPFj0ffsvqlgW1ZLuv+eWBYi9+H/x6avmk4gUQP50QWtbKND+eckYunk4N
         fasg==
X-Forwarded-Encrypted: i=1; AL+hErF9WregK5orvvZgZw0AsdmbiEo6G+P4Wqeimq6ra/E0qWiDOlOYbpsENOpDI3RIgVlXAeSaO+aJdgsBu3kB9w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEtrOs7sawQ3FwbQ8aLDjEx1U3TeiMk/yKLHJYhQrFHzYxd0Lre
	GA9ZJ9OtVohlDj+lpIz3wYqSF0fnMdgLFipHaQM9nD2B1u4C5Ynteheb
X-Gm-Gg: AZFdTZd9J55D7zJf5Rl+wk8+gGVQcLCU8ha0yn01zch1WqX7+IXH3AVlvDcrke90fH4
	O3Q3JG27b0QMewf5a1GRCgNKRjIzf2brq4IVbcgslKzFYkM7oEbzznL44o3XmnJcdeLchTuBxg1
	4ohCoRfe0KwXvTYRKcr/wVuHswDYrayj0uIpvFY8gvHBy53OLQJ0uZHDiPiTe3lf1feCxcEGy0P
	0/gG7fn5ImZR3F/HC3FSnf10NpCszUgLPGzRd+hgU9Q1n5LkfJVu+kgf3E7iuGU9ZPkln/T5sJb
	t/IsxIYVapB3KlUpLWnMBcY5cIMbnrw6MeaBvKdk3wXN2GbLKplk9aI9qESdr6CeWUapuJxvmMC
	QseMp8Vbe4JQvldbWw0E/yn+XRnJG3mGAD+VxM5xvpl3GZCTJbpkv0+hwu34MVZ5/SCq4WTjXqj
	/94NEa5M8KTxlnz2nJ0ePoZKedb+1xMneoNKZMx04yDe3snxGg1HGBAO8yrqGaqAiOIHmxzBqnn
	SaZWldkvgC/emtU7wv3LnwLQbppddxd9ud0kNb0spbC0olqf22mv1NjsSI9iKlAqpbjy3kbijqW
	CooPU4n91nviJQqTbELPj1973OBva+T0jtlmvFSpPzJiA79eazmDQBjmTp0v2j5BD0F7VsJBE8o
	Qs+MBQMAGtnJZByLEEdaVv+Ob0wTECQK2mXKLKMQ3JVc+NiXrZqpG8QrgI5bZgh2CZxEN7BDoe9
	sACn7K3Zo2NHv7ksA+sJUHiagyG/s3BBWQo2i93w6Dvvfpo2ofLQ12vEqqJgq121xGcRXSuAjhq
	mbd
X-Received: by 2002:a05:6871:3856:b0:485:d31b:7764 with SMTP id 586e51a60fabf-5121f6e9e78mr460257fac.34.1797654806139;
        Fri, 18 Dec 2026 20:33:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:00 -0700
Subject: [PATCH v18 10/15] serial: 8250_omap: quiesce DMA IRQ handling
 before shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-10-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_043328_426826_090D3E23 
X-CRM114-Status: GOOD (  15.19  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A pending UART interrupt can re-enable receive interrupts or restore
TIMEOUT_BEHAVE after shutdown clears IER and EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

The shutdown gate already blocks new DMA submissions. Check it in
the IRQ handler under the port lock as well, before processing RX
or changing the interrupt mask.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: 9e91597f2423 ("serial: 8250_omap: provide complete custom startup & shutdown callbacks")
Fixes: c26389f998a8 ("serial: 8250: 8250_omap: Add DMA support for UARTs on K3 SoCs")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index dbbba5af69f8..e1fc84cebfb1 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -820,8 +820,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -839,8 +837,11 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 	/* Discarding RX bypasses the normal end-of-transfer unmask. */
 	if (priv->habit & UART_HAS_RHR_IT_DIS)
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
@@ -1344,6 +1345,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0


