Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF498606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 05:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eSZYxL4F;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIRDpxOP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=; b=eSZYxL4FpB2mgO
	r/fwJiWD07WfHD52WJNP1Lu6/MJwKHxNrx9wJZRL6YINiiXQABtpzeZgb1sputuzf3AvHm0LGlOhc
	ifNL7lIUGkMjZHmN45GGtHeVfwYmVX3uVHmOLtzB4OqVpB1Mx7VmNaLusG8KOUlIFKJ4a4dqMpWIY
	QlRfiK06Cu/SfK7uIB8yAAW3v2POmCWxs+u4B3Fbt+/05GaxWjHjbGW3EUgMmslW/PFTONmo5wdRV
	405+51R70J97lgT1c3+yT9ukLidguaZRO4G/SSxreSmI88/d7q1SnyY2UfrhYugGh2tY2D/+o43KX
	xpOPXmH3rUPeF+PBN8Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuV-0000000CdiZ-2JD4;
	Wed, 16 Dec 2026 05:50:43 +0000
Received: from mail-oa1-x30.google.com ([2001:4860:4864:20::30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhuF-0000000CdWZ-3gBr
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 05:50:30 +0000
Received: by mail-oa1-x30.google.com with SMTP id 586e51a60fabf-483a66818edso906381fac.0
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 21:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400227; x=1798005027; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=LIRDpxOPxI/Gm8hee9jaF3vmPy1Cz8TGSrziGkKTPNT0cJqM8BhWHCkY/bFcDs6gKk
         iopjlPz6SoNHtaFXIwTWK8NtNEQMmIFGe6bPem62vjE0KjhlEe2dh65ZxTKlRFLa81rh
         e3wopcRBLtbO59ZHjPt8+P5MQNx/245HGbCcC0tAqDAWFB94LctVLaimEjQZDcPodVo9
         QkHgxod5HD+TGmUBmdQo1lXodH5nvnklbWYNGKfLkVhkTGUHmLqSJyqetqK7yx6NWJ0i
         R8m+qPt8o74ZVsHOwQFSqueS5Pn46vOzLg1ORhXuJA/VoLvzGyfvmhb9Kvjk7TC3FSrB
         33rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400227; x=1798005027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=1EvmY9k3L85S75LnCCd/dO0gu0kcmbkwZZxNPGaJ4mIanoTEYPpLpY11bq6Qmj+bSt
         4PJpvLk6rGh5hZepvdKOvVGA2uGDGMIcdrdUspQtnvkifxQH67V55GRRZBSVebqRrwW+
         1a2VlPn601A3GvxyXxB6WSxOjyDDPeqx1ussaj3r2oPDktMzH7TjIiJD/tGqoPqCesh6
         5mWC9tpn4E23hXV0bw4Jx/yGVjo/n44BJrZrfsF0foBMk2YDwLoqFUBJABd0syR8yrRt
         aulGc6f1CoPMrSWzVcnGVaOUb4TDfYq7iy1ljimMMSTLexTh6Hrc7y4BAOLm0i7yXgJ2
         zIQw==
X-Forwarded-Encrypted: i=1; AL+hErFu46DAt0AO7QPdqhN3iycr2M7LjKi562oxEBHviW1/Aj/+pDZQlrujkDqg7qFGoSsTWl54ZCnke19ab/gJsA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEmVLrCZXyZDmYkOkBCXBbtafIiQx6KwTKtdfKDvlL6MhA8aK+e
	e19RfHZkA6ekbWN2lgz5BaFkmhEEzjnLZZiGlQri+lnhej8LyES+rRsY
X-Gm-Gg: AZFdTZe5TdzNlaHUPWijiKBySraY823VU8X18wu19yVVqDas5qFnjbF0xb00posEPAr
	y+iZZL5w55Brg1q5jrQ3Pc4fkvOZ5WhlP4qjVeZtq2/lucZYP053Wd1FzKE5T/oA4xR2814eqpl
	3OK/8c4xm4rx/Vfj6EiMXa9wtz9sXet/pCMS+m8GucLa3oDDmTV+LnRZEOBCoyNk6bNADt/Qbpv
	jLoMBKMG8PVBgxvtU7l5V11vyodmm0qKRiLRPpxgpGH2MgzVaag3DVwzqvUiuzZY8jp2onEn5l7
	Jln2c2N7FKZhHmQjXjku7Z1teDbaqpXU3lj1sf1OB/8BapipNRHwUTTOGssYx8YXH1+DJ+uPh36
	ydaofCgWn5z6snjnDMYBcKydIixGfJTZBUvR7dLor2mD/P8MqRgDBQitMio7il1KtgI7JHs1CQ4
	Fx+IiADwRRK1rJvp8P4VCydYW2SxkN/HrfbXK2fAHl5AW9jBTrhe5csKLYxwCeo8wF3cruemB5x
	Wkvq57dB6ZIN8ARILysFTC7bdkt0yTvqlARLJVinhjS5dPE2EXKkxIrYvvHSIcNO/G9ScKA3CGn
	UtiyaeJM7z6Br8DRWfRIl0hnRDb3moaLwVuJVTgBzhaP9BrV+wa581TvHPiZoCkTFDdpRroP/mS
	fAs9U2NNl7DuPBMHgyscB8S8ZrkyRnh7VfYI+OEBvnGac7s8amSORxgbLQZ4aE7HQ5vUPUAFt2y
	ntBQvBwbvrdo/1zjEaQ2UWA19sm40/F6xZ5qQIgMNRItUZS7mqo/kaCeXD7g4uNKmHP3SbZjQum
	7M=
X-Received: by 2002:a05:6870:d40c:b0:4a7:4a7a:1e27 with SMTP id 586e51a60fabf-509288cd091mr1431151fac.48.1797400227084;
        Tue, 15 Dec 2026 21:50:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:13 -0700
Subject: [PATCH v17 4/9] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-4-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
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
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215028_530752_9B3A481E 
X-CRM114-Status: GOOD (  12.78  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A pending UART interrupt can restart RX DMA after the final flush or
restore TIMEOUT_BEHAVE after shutdown has cleared EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

Check the existing DMA shutdown gate under the port lock in the IRQ
handler so a queued interrupt cannot restart receive processing after
the final flush.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 818524da0d7c..6bc147769682 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -789,8 +789,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -804,8 +802,12 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
+
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
@@ -1302,6 +1304,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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


