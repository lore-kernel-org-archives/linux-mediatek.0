Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0850B606A68E
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 02:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=twzk+kKU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AakGq0c5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DJrm1nvlBMXdmVNKxZhcLq1xi/lP8OH12zNmoWGI0os=; b=twzk+kKUm5MOOmCA3+EPAPt8oD
	IFBJJdYRDN4YH7+JdXtnlxoJw0sSlVsUgBnOjhOzAjRpfI9uL0VmhcWylzoR2eg/r7IYZleqylNjI
	O9H5FbsuFXV+Og9dqYxubbhB8+w8v/dxbh2hDpPDsC8xq+oe44LfNAKuXUkWb99ORhvb+ro2/hWRP
	xgH0BtiYUnFcMEgAq0BW3ZYKE5MfcBEOFtxkfo+APi2DuoabAQF+2Afkqa7QTq2HlC2N1EvuL3zT3
	d8ivgRjtCWV2P+4igUQFjhLWkrXedsh/ZK2t53JGx97Lnk5iwt70VDw+0j8OXB1dBSGDJ38LVTeSi
	ebqJ7HNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdejE-0000000C6Fe-1up8;
	Wed, 16 Dec 2026 02:26:52 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdejB-0000000C6CA-2UKJ
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 02:26:51 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-864b9111becso830302a34.3
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 18:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388008; x=1797992808; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DJrm1nvlBMXdmVNKxZhcLq1xi/lP8OH12zNmoWGI0os=;
        b=AakGq0c5930MPX9OU9PCjXnAJRsB3RP6eEG+LXMUIAefoAa0Mf5F5KvPz0mkWiqOFi
         CjwXnUEJgd/cYiDKaqMeSJUhHK3EnfCEuy8CfTGvdKqacUzrf/3jXbgingbab+cAU3bb
         zVrYPXBd2japSHN0px1t+RpRaM9EOEV0kGDPOqQNLuftviGFSW7MXffd8+KT4rTJRClg
         bc7nYdWbKUB0X5Yw+3Wn02Gu6yKPRJerq9wmm/4nbsGk017pFwgkx/ymk6OIAbAfQhCY
         JXwO8+x6IRpeKXOJaOXytCcoY7F7LxB8mKp4Q93Xj8KF0WgCLhlZYmvrHMhIuYVabj3b
         0EAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388008; x=1797992808;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DJrm1nvlBMXdmVNKxZhcLq1xi/lP8OH12zNmoWGI0os=;
        b=GNJePlTpc5YBSW4k+zNcIOg1FfNiynN2C3KQ8sOKZX702btyS4qxYIE7b48/VGhW/6
         AxS0Usw4TXonHQzqUzU47qBgXGmEpj1Z1M/S/4Q4S5eQAXhl5XI0AlsVnA5j/lfIGkbM
         pkxaQDqaSLlxHOSosjSp4Oee4BMir8ieRNq19OC+fte22NVB4DwlObyVCCjNcQ2ioces
         JvvXHonieXIeFV1TqDN40sq6P90tmA3W99SSr855R/6x8OjDUC+wFTB/cHdovXr5OjjB
         +rsdSS5dEenB7ZvrtUAbjfnThn0XC2nozfd5hm7qblS3w7dqRim4XES/PYMX75MjstTH
         cW6A==
X-Forwarded-Encrypted: i=1; AL+hErH0AfUlQp7VHH9zxHuiheuayDSU39DeBRWyXByKrdrSjXRXrppXwQh0DLyfQkQUfQS/J/MaBGXLicp6+KqCBQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFAaSZf7K//hglRsIl6zbU6g1bWwwqPoU769mHHaVzjNAR48X+S
	dfF2b6Xg31HI4iafLt/y621W9qpbGBvZN5MkvUnMboGzfamfeBkyqDYI
X-Gm-Gg: AZFdTZfESwbOU0Pl7NmYLsOzwXJa7gApqTQDRyGKp3iwiIeCRkIWI6+VNUaZNOCt1+J
	H4QA0P43uiDLIsxFurNki28PIjeaRTaHWdenXNXrpfuSZUowmyI1HfI8IVfYoR2xlis5U07lf2S
	7Kdu3CJ52Et8xFLq7OP2oZ0WQs2SgY+de1uDbfex72pvy/byuqrhJoRYoFqATK+qiXrV9doUj+o
	2MRkOKSuPZGZEpYZL9An9jI7++klOEfzKBwIKk5r1RqOsHRSJ+MbpzjVmGgfTy/0qHSTV3gUUzk
	7bvlemgGqulz08MGlJmL1nuirvPAeBZ/X+thC9eTfO9EuyuJ3xTlwnkUdqwbEWu3hPEFTXGA2Jg
	qAXLEgA0UdYR3frigJJFGSHquvHI5r9dRV8keaxUZppgqO/PUw0OcTwPXFk2uH2ngRv5bU4SvJU
	vXym78mhABZenSkkZpADS5wyd5XOSWfzTtF4IJwK60DCUvGbVhQ2nVDEneIAbSF7fIp23cW1HhG
	1nxWL0KLR4HkEXv0WKHfRD/66xZOAeOPCv5FR8msqvW7bsY3MhQD+HcGGpxsQNqjsZHy8f6k0Vy
	GhsyB8juKAijE4m4cp6Ok46fOF/PuzF9yaPfmShAm6qduCcINOzZJIOeSOjHUhlJfAnZkurp1o1
	C9IJDgarlbCi6UshsH1hciI+4XcQPRSHxXbo5Y9KU64UnG4kOEISIokK2HEgEltBhIphxrnV7ec
	YdMsJdhiUI68Vj8VqFqWtKOlzSntGHSB3BRYnTFQdRz3KMQ3fFErEv8o6/34rpipAIYO1hdxylX
	eAJoZg20PIoUCZi3M0DaJKsVw==
X-Received: by 2002:a05:6830:a216:10b0:866:1c15:a467 with SMTP id 46e09a7af769-8661c15a63cmr581915a34.16.1797388008408;
        Tue, 15 Dec 2026 18:26:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA
 handling
Date: Tue, 15 Dec 2026 19:26:37 -0700
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/31Py26DMBD8FeRzjbETksKp/1HlYMxitgFD7AURR
 fx7DORcaaXVaF6aFwvgEQIrkxfzMGPAwUWgvhJmWu0scKwjZipTF6nkmYep6pH4ZtMd/1Z5xht
 cIPBZ8uKir+Z0rZqiARYTRg87FwN+bweO9j8wtEV+FB4eU6ylQ8YqHYCTByiTlmgMpRAWKb2Dd
 9Clg7dinCoRTC86dNMiDmLTCOvB3ltB9EwjTOLnDhZiW3WLgQb/3HfOcm/6TMr/nRQv46eqNoW
 uG5Vr+WN7jV1qhp7d1nV9A3ZoMl9BAQAA
X-Change-ID: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, stable@vger.kernel.org, 
 Leo Yu-Chi Liang <leo.liang@sifive.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 John Keeping <jkeeping@inmusicbrands.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_182649_676387_975E325F 
X-CRM114-Status: GOOD (  17.24  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series combines eight previously posted 8250 submissions and
applies directly to tty-next.

Patches 1-5 prevent a reused port from calling the previous driver's
divisor or RX trigger handlers and fix baud rate changes on busy
DesignWare UARTs.

Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
account for dropped input and fall back to PIO if DMA setup fails.

Patches 9-10 program the Renesas RZ/N1 UART with the length of the
current DMA block, including when the transmit buffer wraps.

Patch 11 accounts for completed transfers and stops DMA callbacks
from restarting a closing port. Patch 12 lets serial core shut down
OMAP ports on removal so shutdown cannot race the first open.

Patches 13-15 keep software RS-485 direction changes in sync with
the transmitter across timer expiry, DMA flushes and live changes
to the port configuration.

Patch 16 blocks late TX starts during shutdown, honors the RS-485
post-send delay and releases the transmit runtime PM reference.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Keep DesignWare UARTs in loopback through divisor programming and
  LCR restore. Pause DMA across the bank switch and avoid clearing
  the FIFOs when the UART is idle.
- Use the TXEN workaround for the final TX interrupt after DMA
  completion, cancellation or a delayed start.
- Check both THRE and TEMT before live RS-485 changes. Update GPIOs
  under the port lock when possible and reject changes that would
  need sleeping GPIO writes on a console.
- Cap the shutdown drain at one second and avoid repeating the
  serial core drain on suspend. Preserve the post-send delay.
- Link to v1: https://patch.msgid.link/20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com

Changes since the separate submissions:
- Clear stale divisor callbacks on removal and direct replacement.
- Pick up Leo's Tested-by for the DesignWare divisor fix. Try DLAB
  first on fractional ports, retry the full update on BUSY and
  preserve the console's interrupt mask.
- Split RX trigger cleanup on removal from replacement on registration.
- Keep a full aligned RZ/N1 buffer in one DMA block and synchronize
  the buffer and arm the UART before submitting the descriptor.
- Account for completed TX DMA blocks during shutdown on both generic
  8250 and OMAP so resume does not retransmit them. Preserve RX data
  from completed transfers and paused timeout flushes, and serialize
  the final OMAP RX flush with its callback. Let an in-flight MediaTek
  RX callback finish copying data without submitting another transfer.
- Separate OMAP removal, RS-485 timer expiry, DMA flushes and live
  configuration changes from the TX runtime PM fix.
- Mask THRI and clear pending DMA retries when blocking TX at shutdown.
  Honor the RS-485 post-send delay even when shutdown precedes the
  final TX interrupt. Keep the original deadline if already armed.
- Consume the RS-485 start timer before synchronous TX and ignore
  stale callbacks when either timer has been rearmed.

Previous submissions and their revision histories:

1. DesignWare fractional divisor (v5)
https://lore.kernel.org/r/20261204-submit-serial-8250-dw-divisor-v1-v5-1-722389dea6aa@gmail.com/

Changes in v5:
- Rebase on current tty-next for resubmission.
- Add Andy's Reviewed-by.
- Link to v4: https://patch.msgid.link/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com

Changes in v4:
- Leave fractional-divisor calculator selection in dwlib, removing the
  platform driver's DLF capability check and getter assignment.
- Preserve dwlib's existing getter callback through a static wrapper
  around the shared calculator, as requested by Andy.
- Link to v3: https://patch.msgid.link/20261026-submit-serial-8250-dw-divisor-v1-v3-1-7dbd194e1f38@gmail.com

Changes in v3:
- Move the fractional-divisor support check into the shared DLF setter,
  allowing the BUSY-safe platform setter to call it directly, as requested
  by Ilpo.
- Rebase onto current tty-next.
- Link to v2: https://lore.kernel.org/r/20261024-submit-serial-8250-dw-divisor-v1-v2-1-032ca5338359@gmail.com

Changes in v2:
- Share the fractional-divisor calculation and DLF write through exported
  dwlib helpers, and use them in the platform driver as requested by Andy.
- Select the fractional calculator only when DLF is implemented, preserving
  the existing core calculation for integer-only ports.
- Link to v1: https://lore.kernel.org/r/20261023-submit-serial-8250-dw-divisor-v1-v1-1-f452d4bb1b1f@gmail.com

Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com

Changes in DMA cancellation v4:
- Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
  discovery, writing DLF and DLL/DLH only after confirming DLAB.
- Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com

2-3. RX trigger callbacks (v3)
https://lore.kernel.org/r/20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com/

Changes in v3:
- Rebase on tty-next after c7f84eab214a, keeping its GPIO cleanup
  before clearing the RX trigger callbacks.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-rxtrig-lifetime-v1-v2-1-86264f63cefa@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Explain why access through sysfs does not require an open port.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-rxtrig-lifetime-v1-v1-1-731b78d5003d@gmail.com

4. Intel MID receive timeout (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com/

Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-mid-rx-lock-v1-v1-1-2b9afdf869d7@gmail.com

5. RX DMA accounting (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-rx-accounting-v1-v2-1-f84eb4abbb2d@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-rx-accounting-v1-v1-1-c11795914ab4@gmail.com

6. DMA channel configuration (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-config-errors-v1-v2-1-fbfbd59a41bc@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-config-errors-v1-v1-1-c067587d1ef2@gmail.com

7-8. TX DMA length and flow control (v5)
https://lore.kernel.org/r/20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com/

Changes in v5:
- Point patch 2’s Fixes tag at the change that first submitted both FIFO
  segments in one TX DMA descriptor.
- Link to v4: https://patch.msgid.link/20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com

Changes in v4:
- Keep the reviewed length-ordering fix as patch 1.
- Limit peripheral-controlled TX to one contiguous block per handshake.
- Link to v3: https://patch.msgid.link/20261204-submit-serial-8250-dma-tx-length-v1-v3-1-7a6250992bd6@gmail.com

Changes in v3:
- Rebase on current tty-next for resubmission.
- Add Miquel's Reviewed-by.
- Link to v2: https://patch.msgid.link/20261023-submit-serial-8250-dma-tx-length-v1-v2-1-c3106ef4d2df@gmail.com

Changes in v2:
- Correct the Fixes tag to the kfifo conversion, as pointed out by
  Miquel Raynal.
- Add Cc: stable@vger.kernel.org.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-dma-tx-length-v1-v1-1-18cecc89a099@gmail.com

9. DMA shutdown (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com

10. TX runtime PM (v4)
https://lore.kernel.org/r/20261213-submit-serial-8250-tx-pm-shutdown-v1-v4-1-5047034d69be@gmail.com/

Changes in v4:
- Restore the RS-485 idle direction after masking IRQs and releasing DMA,
  before the final FIFO reset.
- Stop late TX interrupts and DMA callbacks from refilling the transmitter.
- Link to v3: https://patch.msgid.link/20261210-submit-serial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com

Changes in v3:
- Drain software RS-485 timers before generic or OMAP shutdown.
- Serialize the final TX PM put with CTS changes and allow TX on reopen.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-tx-pm-shutdown-v1-v2-1-f32936284ef7@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-tx-pm-shutdown-v1-v1-1-0e894afa3bb8@gmail.com

---
James Hilliard (16):
      serial: 8250: clear divisor callbacks when removing a port
      serial: 8250: replace both divisor callbacks on registration
      serial: 8250_dw: preserve BUSY-safe fractional divisor programming
      serial: 8250: clear RX trigger callbacks when removing a port
      serial: 8250: replace both RX trigger callbacks on registration
      serial: 8250_mid: lock RX DMA timeout flushing
      serial: 8250: account for partial receive DMA delivery to TTY
      serial: 8250: check DMA channel configuration errors
      serial: 8250: calculate TX length before preparing DMA flow control
      serial: 8250: limit peripheral-controlled TX DMA to one block
      serial: 8250: prevent DMA callbacks from restarting a closing port
      serial: 8250_omap: let serial core shut down the port on removal
      serial: 8250: ignore stale RS-485 timer expiries
      serial: 8250: keep RS-485 direction through TX DMA completion and flush
      serial: 8250: serialize live RS-485 changes with transmission
      serial: 8250: release the transmit PM reference on shutdown

 drivers/tty/serial/8250/8250.h       |  89 +++++++++---
 drivers/tty/serial/8250/8250_core.c  |  26 ++--
 drivers/tty/serial/8250/8250_dma.c   | 117 +++++++++++----
 drivers/tty/serial/8250/8250_dw.c    | 137 +++++++++++-------
 drivers/tty/serial/8250/8250_dwlib.c |  13 +-
 drivers/tty/serial/8250/8250_dwlib.h |   1 +
 drivers/tty/serial/8250/8250_mid.c   |   6 +-
 drivers/tty/serial/8250/8250_mtk.c   |   3 +-
 drivers/tty/serial/8250/8250_omap.c  | 112 +++++++++------
 drivers/tty/serial/8250/8250_port.c  | 268 +++++++++++++++++++++++++++--------
 drivers/tty/serial/serial_core.c     |  84 ++++++++---
 include/linux/serial_8250.h          |   1 +
 include/linux/serial_core.h          |   4 +
 13 files changed, 635 insertions(+), 226 deletions(-)
---
base-commit: 64a2533d276e3799993c5591b1e657fb6b48c1f2
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


