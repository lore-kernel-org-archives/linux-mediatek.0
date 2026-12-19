Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52907606A68F
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 22:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WjeLsnPd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUcqmXQ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=91onUNaG4MDUkWTGnZ+Z0MELJ2rxal4qEbQCQZ16nAI=; b=WjeLsnPdIF8dyqWeTeTXzeRraS
	S7JvwWztW/8wIHgI6Xqvq4sDGUefLkY4gVjGn/5zVO3f+xtTicnKpTL5Bf2PZBTYFStgsYyx2eN+O
	/QHPPAVbau0uNDAjpcqv1UzW6BIqu6n+jOxexu1hwHbmesWcN1gvCMZen39MgVbwJyD4WS0YjUMho
	o2xSnhBvAxPOCCj73T5qLEhhNzzcqBbpC4tVzn5YOCpUbfjeh51mReihw5oVc02bETolsZbUj5QN6
	kR9gHiux2sWeduHzCqYNXUVg/3WyNv5nJAzCsZul7ub5beGZWdDH4ASI8FJ22eVuQYrzyH7xgfLtd
	CiFl/toQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37f-00000005O7Q-0IMp;
	Sat, 19 Dec 2026 22:41:51 +0000
Received: from mail-oo1-xc31.google.com ([2607:f8b0:4864:20::c31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37b-00000005O6O-392n
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 22:41:49 +0000
Received: by mail-oo1-xc31.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so1842785eaf.2
        for <linux-mediatek@lists.infradead.org>; Sat, 19 Dec 2026 14:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720107; x=1798324907; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=91onUNaG4MDUkWTGnZ+Z0MELJ2rxal4qEbQCQZ16nAI=;
        b=yUcqmXQ61wPlJriaD90ULIkERAPtsdnl3ptEmMg1HQPKTUbxOx2DsjwKEyOoqTfHTn
         FH7UopOpaQHZIcKyiCeJBzDmrA35Eiym6nfDS23LeIGTYjQxMQ/UbgGD7spT2RiRS1xt
         9PpWG7E0K7t/I/8dtqvvtsbB9JnF/DoUnq0gUukUlO/G66czuXfnUKbpJ/RXdywMECTK
         jIixoA4L8ZzlhZyVde0PHAFENiFKSFwzmRpv6/d/FzHPc7lcEqThBtD7MV2sZZ2ozeM0
         lVQ4ZKr3a4sr7bq9m9aZwEkSnUkDZO3bLtigvKiy5vecD4j8SLsqbTEOtNdTC9rpbEt0
         C0hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720107; x=1798324907;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=91onUNaG4MDUkWTGnZ+Z0MELJ2rxal4qEbQCQZ16nAI=;
        b=PqKTdnaXZJio/n4OBYxmyLtCEqz4RtbwphRKQi227KaZwD8oR8riHPhFDjqytkOGYQ
         JEtaUfuA/gSi4baYUA8ZOjRGf7+F9mGyxyfeAv6d4pOYtiliDytwatsYf8+zTRIadszR
         O25RXRkhVtaLf4+rT8AqqsuNeaCqhvfdu2trpoVMX5j/AW7N7ciY6DhPKz1lKHdsTUMC
         4xrTJRwsxxNa5qWBbDJOIsiD2PExaZzjs93eq677MnPWx8vkrKQN9H6mXbDCOUGmUvIR
         KajrIHvwtYL9FVoAis/xnXgiWwVWBoUzME6+U53ZRj+Vo7mZRKFSuTmKbMhu9OtzNp/Y
         cHHg==
X-Forwarded-Encrypted: i=1; AL+hErErqGIBA7tGNGiE3tjE+B8YcT4bxOQz89E2uXdksz/6XIYnTCwHMLDKMrK8e5s/ouoaDTroFXmG7EYjwCDNTA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEI8SaeOQtvH/V+IVs0QetGRgAy8QdDNAH1lXeFD29kD1BM28SC
	2DGhhZ++yiT8Mmxvw1p69YSgBgUs7gVlwpN/7LdeVy7lgPlPu67RzAqu
X-Gm-Gg: AZFdTZcr8wTUy7ekcgCyzLazbD/UGZffL4Y1i+gUJfNO24i6zhkY4DRcc25G8eqrYcB
	vhCDVoMZPyxuF4Xh8cO647kZfeKYOUzAwu3R6OEOonwJPWZhuIdCPMhqt7sVewzvVXPdrJqYUCi
	QuBTbjyOQPMxfmmsyrtdPGzqWBziFYLqhb54u45VRUSYlFSeluzV2uMYqikI2aucdA34Qdl+kWi
	i6lnAdR0eg7QWD5fFCyWu4vJ76T15hysGSouyckhd7eITBz0jMVQkY6NkV4B9Y+axt8Z/KbNdSc
	uUPLDjNuVm4L719FgjWWrtpddovZvxyJ8PKsGiX8vYV5xZWQQLBlNlPEuKGDKqhaQ9ccvUI7Bht
	6+aVDD9D2FrKNu9aq8IQsnxPr0i5sPRVQxaLUQJC8VnTKJxIsd+LWj45uzSUXGE0SDfREab+tet
	XniWaLAr4f7a6CLusxXuYgMKLIs92/epqAJ/CupYla6UuaODiTSAOv9sjP8ja1jFFW0hKXNHysa
	SeyRQrjHudrUZdu5ru3xpTwCDJ7zR0zfDnAYXd6QxtExyJpxL4YVaEmQypC6fGVCFdx+xPRP/Xf
	2JWUQHpWFIyb0S9sxLNyKKuUV4nV1Ywh2TlQaeeN47+ij/gJISgPKMsx3pzMabHKKyWK8dnqwr4
	3mm44TkzpJFsJDESM51ka2n6nFLIDaYERh9I9Bg7lnw64oXgHDvS0RFBXSRAxpvQqjLi4UDya/h
	t4C0+3DmShg8kecc3TqbcrI4SzWlX6qCFeT6Mn0mUmxJ/dkEspPeVz3HYSPmLMy8baEtsvcvOqI
	m9g
X-Received: by 2002:a05:6820:1391:b0:71b:3f6d:6144 with SMTP id 006d021491bc7-72ec79b0becmr2008416eaf.32.1797720106616;
        Sat, 19 Dec 2026 14:41:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 00/25] clk: send abort notifications when a parent
 change is vetoed
Date: Sat, 19 Dec 2026 15:41:31 -0700
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwW6DMAwG4Fepcp632AEKPe09ph6SYEq2AlWSo
 k4V776kOwz1gCbl8sf2p/8uAnvHQRx2d+F5dsFNYwrly07YXo8nBtemLEhShZIQwtUMLoI9f8F
 Fex4jaDP5CDOCaUiRtrVqWxQJuHju3O2Bfxx/c7r+ZBuzmDeMDgzG69H2+Suhbxke+RbzuHchT
 v77UW7GzPyrR3oI1KgKa6yJOvt+GrQ7v9ppELnHTH8UodykCCSUHXEtKyyaAp8ptabUJqUSZVP
 3usG9trJ9poo1VW5SRaI6w53at6mZ5DW1LMsP4a/5QNYBAAA=
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Michal Simek <michal.simek@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-mediatek@lists.infradead.org, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-rockchip@lists.infradead.org, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_144147_960320_42574A74 
X-CRM114-Status: GOOD (  23.32  )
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

When a driver vetoes clk_set_parent(), the mux keeps its old parent,
but drivers that prepared for the switch never get an abort. A timer
can keep a divider chosen for a rate increase that did not happen.
On a veto, clk_set_parent() now notifies those drivers and returns
-EBUSY without asking the provider to switch parents. A provider
failure also sends ABORT so callbacks can restore temporary dividers.
The core then refreshes the rate cache while preserving the rates
consumers requested.

The clock core still stops PRE at the first veto. It sends ABORT only
to the clocks PRE reached, using the same old and proposed rates. On
the vetoing clock, ABORT restarts at the head of the notifier chain,
so a callback can receive ABORT without having received PRE. Only
PRE can be vetoed. A new SRCU helper lets POST and ABORT reach the
rest of the chain even if one callback returns an error.

A notifier can also trigger a nested change with the same rates. A new
helper lets drivers match a completion to the PRE that changed their
hardware. Cadence and Rockchip I2C can then avoid rewriting registers
if they never changed the dividers. OMAP SSI resumes only the ports it
quiesced and keeps the TX divisors for the unchanged rate. Tegra20
EMC restores timings only if it programmed its shadow registers.
Ingenic DRM unlocks its pixel clock mutex only for the change that
acquired it.

For clk_set_rate(), send ABORT when both the input and output rates
stay unchanged. If a divider compensates for a new input rate, send
POST so the divider stays in place. Other consumers can then adjust
their prescalers, I2C dividers and power-domain votes to the actual
rate rather than the proposed one.

If a provider cannot resume to calculate a proposed rate, fail the
request instead of assuming the clock passes its input through. Hold
runtime-PM references on paths to prepared notifiers before changing
rates, so a failed resume cannot leave them restoring state under a
partially changed clock tree. Keep notifier chains on each clock so
dispatch visits only the handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v5:
- Send POST when a divider compensates for a changed parent rate and
  check the rate seen by a second consumer in the clock KUnit tests.
- Use the resulting rate on POST for the ARM global timer, Cadence TTC,
  Tegra power domain and Rockchip I2C controller.
- Hold runtime-PM providers on notified rate-change paths before changing
  parent rates; return a resume error and release earlier references.
- Propagate resume errors when calculating proposed rates for both
  rate and parent changes. Cover both failures and retries in KUnit.
- Keep reporting Tegra30 EMC completion errors without stopping POST.
- Preserve the proposed rates in ABORT after a provider parent-switch
  failure, and recalculate cached rates after callbacks restore dividers.
- Preserve requested rates across a failed parent switch so lifting
  a temporary rate limit restores the consumer's request.
- Cover failed provider switches, retry and rate limits in the clock
  notifier KUnit tests. Split the parent-change tests from the rate
  change and runtime-PM tests.
- Release the Mediatek mux notifier guard if selecting bypass fails.
- Reject Cadence I2C input rates that would exceed the requested SCL
  frequency even with both dividers at their maximum.
- Split out the Cadence I2C clock enable leak on unsupported atomic
  transfers.
- Keep Cadence I2C clock references balanced after failed resume and
  validate rate changes while the controller clock is gated.
- Keep the Cadence I2C input rate stable while probe caches the
  initial dividers. Fail probe if the common clock framework cannot
  register the notifier for subsequent rate changes.
- Defer blocking new Cadence I2C transfers until the clock core pairs
  PRE with POST or ABORT for both parent and rate changes.
- Document the SRCU context of completion notifications.
- Link to v4: https://patch.msgid.link/20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com

Changes in v4:
- Serialize Cadence I2C divider updates with clock gating and resume.
  Reject nested changes while a prepared increase is outstanding, even
  if the controller has suspended. Use the resulting rate on POST.
- Pair the Ingenic DRM pixel clock mutex with the change that took it.
- Allocate the first change record alongside the notifier chain under
  the prepare lock.
- Rebase on clk-next.
- Link to v3: https://patch.msgid.link/20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com

Changes in v3:
- Keep clk_set_parent()'s existing stop at the first veto. Record the
  clocks reached by PRE and replay their saved rate pairs on ABORT,
  including across nested parent changes.
- Match driver cleanup to the change that prepared the hardware. Let
  peer callbacks unwind if a Tegra power-domain update fails.
- Keep the Tegra30 EMC usable when either timing check rejects a rate.
  Restore Cadence and Rockchip I2C dividers only after a prepared
  clock increase.
- Pair Tegra20 EMC timing updates with successful preparations.
- Let POST and ABORT reach all subscribers despite callback errors.
- Abort outstanding preparations if clk_set_rate() skips POST. Keep
  notifier chains on the clock they monitor.
- Clarify how a veto affects later notifiers on the same clock and which
  rates are reported on success.
- Use KUnit-managed lifetimes throughout the mux notifier fixture and
  cover child POST suppression, a temporary divider, nested changes,
  multiple handles, completion errors and a retry after an unchanged
  rate.
- Rebase on clk-next.
- Link to v2: https://patch.msgid.link/20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com

Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (25):
      clk: tegra: do not stop clock change completion notifications
      memory: tegra: Leave the Tegra30 EMC state unchanged on clock abort
      clk: let notifiers match completion to their preparation
      soc/tegra: pmc: unlock only for a prepared PCLK change
      clocksource/drivers/arm_global_timer: Restore only a prepared prescaler
      clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock change
      serial: xilinx_uartps: Do not reset FIFOs after an unprepared clock change
      clk: tegra: Restore the power domain only after a prepared increase
      HSI: omap-ssi: Resume only ports quiesced for a clock change
      clk: mediatek: Restore the bypassed mux parent only for its clock change
      i2c: cadence: Reject input clocks beyond the maximum SCL divisor
      i2c: cadence: Check atomic transfer support before enabling the clock
      i2c: cadence: Restore dividers only for a prepared clock increase
      memory: tegra: Restore Tegra20 EMC timings only after preparation
      i2c: rk3x: Restore dividers only for a prepared clock increase
      drm/ingenic: Unlock the pixel clock mutex only after preparation
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Propagate runtime PM errors when predicting clock rates
      i2c: cadence: Keep master transfers out of pending clock changes
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent changes
      clk: tests: Check rate change completion and runtime PM errors

 drivers/clk/clk.c                         | 526 ++++++++++++++-----
 drivers/clk/clk_test.c                    | 825 +++++++++++++++++++++++++++---
 drivers/clk/mediatek/clk-mux.c            |  25 +-
 drivers/clk/mediatek/clk-mux.h            |   2 +
 drivers/clk/tegra/clk-device.c            |  36 +-
 drivers/clocksource/arm_global_timer.c    |  88 ++--
 drivers/clocksource/timer-cadence-ttc.c   | 135 +++--
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c |  12 +-
 drivers/hsi/controllers/omap_ssi.h        |   3 +
 drivers/hsi/controllers/omap_ssi_core.c   |  32 +-
 drivers/i2c/busses/i2c-cadence.c          | 245 ++++++---
 drivers/i2c/busses/i2c-rk3x.c             |  26 +-
 drivers/memory/tegra/tegra20-emc.c        |  21 +-
 drivers/memory/tegra/tegra30-emc.c        |  36 +-
 drivers/soc/tegra/pmc.c                   |  14 +-
 drivers/tty/serial/xilinx_uartps.c        |  16 +
 include/linux/clk.h                       |  83 ++-
 include/linux/notifier.h                  |   2 +
 kernel/notifier.c                         |  40 +-
 19 files changed, 1714 insertions(+), 453 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


